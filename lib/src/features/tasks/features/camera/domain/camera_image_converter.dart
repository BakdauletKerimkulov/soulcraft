import 'dart:io' show Platform;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

/// Converts [CameraImage] frames to [InputImage] for ML Kit.
///
/// Handles correct rotation for iOS/Android and YUV_420_888 → NV21
/// conversion on Android (the camera plugin doesn't always honour
/// `ImageFormatGroup.nv21` on older devices).
class CameraImageConverter {
  CameraImageConverter(this._description);
  final CameraDescription _description;

  static const _orientations = <DeviceOrientation, int>{
    DeviceOrientation.portraitUp: 0,
    DeviceOrientation.landscapeLeft: 90,
    DeviceOrientation.portraitDown: 180,
    DeviceOrientation.landscapeRight: 270,
  };

  InputImage? toInputImage(
    CameraImage image,
    DeviceOrientation deviceOrientation,
  ) {
    final rotation = _rotation(deviceOrientation);
    if (rotation == null) return null;

    if (!kIsWeb && Platform.isIOS) {
      final format = InputImageFormatValue.fromRawValue(image.format.raw);
      if (format != InputImageFormat.bgra8888 || image.planes.isEmpty) {
        return null;
      }
      final plane = image.planes.first;
      return InputImage.fromBytes(
        bytes: plane.bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: rotation,
          format: format!,
          bytesPerRow: plane.bytesPerRow,
        ),
      );
    }

    // Android → convert YUV_420_888 to NV21.
    if (image.planes.length < 3) return null;
    final nv21 = _yuv420ToNv21(image);
    return InputImage.fromBytes(
      bytes: nv21,
      metadata: InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation,
        format: InputImageFormat.nv21,
        bytesPerRow: image.width,
      ),
    );
  }

  InputImageRotation? _rotation(DeviceOrientation deviceOrientation) {
    if (!kIsWeb && Platform.isIOS) {
      return InputImageRotationValue.fromRawValue(
        _description.sensorOrientation,
      );
    }
    final compensation = _orientations[deviceOrientation] ?? 0;
    final sensor = _description.sensorOrientation;
    final rotation = _description.lensDirection == CameraLensDirection.front
        ? (sensor + compensation) % 360
        : (sensor - compensation + 360) % 360;
    return InputImageRotationValue.fromRawValue(rotation);
  }

  /// Pack YUV_420_888 into NV21: [Y...Y][VU VU ...].
  Uint8List _yuv420ToNv21(CameraImage image) {
    final width = image.width;
    final height = image.height;
    final ySize = width * height;
    final uvSize = ySize ~/ 2;
    final out = Uint8List(ySize + uvSize);

    final yPlane = image.planes[0];
    final yRowStride = yPlane.bytesPerRow;
    int dst = 0;
    if (yRowStride == width) {
      out.setRange(0, ySize, yPlane.bytes);
      dst = ySize;
    } else {
      for (int row = 0; row < height; row++) {
        final src = row * yRowStride;
        out.setRange(dst, dst + width, yPlane.bytes, src);
        dst += width;
      }
    }

    final uPlane = image.planes[1];
    final vPlane = image.planes[2];
    final uvRowStride = uPlane.bytesPerRow;
    final uvPixelStride = uPlane.bytesPerPixel ?? 2;

    for (int row = 0; row < height ~/ 2; row++) {
      for (int col = 0; col < width ~/ 2; col++) {
        final uvIdx = row * uvRowStride + col * uvPixelStride;
        out[dst++] = vPlane.bytes[uvIdx];
        out[dst++] = uPlane.bytes[uvIdx];
      }
    }
    return out;
  }
}
