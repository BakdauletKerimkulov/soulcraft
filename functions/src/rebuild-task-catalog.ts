import * as admin from "firebase-admin";
import { onDocumentWritten } from "firebase-functions/firestore";
import { onCall, HttpsError } from "firebase-functions/https";
import { TaskDoc } from "./core/task-schema";

const db = admin.firestore();

async function rebuild(): Promise<number> {
  const tasksSnap = await db.collection("tasks").get();
  const tasks = tasksSnap.docs.map((d) => ({ ...d.data(), id: d.id } as TaskDoc));

  const indexRef = db.collection("taskCatalog").doc("index");
  const existing = await indexRef.get();
  const nextVersion = (existing.data()?.version ?? 0) + 1;

  await indexRef.set({
    version: nextVersion,
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    tasks,
  });

  console.log(`Rebuilt task catalog index: version=${nextVersion}, tasks=${tasks.length}`);
  return tasks.length;
}

/** Firestore trigger — runs on any change to /tasks/*. */
export const onTaskWritten = onDocumentWritten("tasks/{taskId}", async () => {
  try {
    await rebuild();
  } catch (e) {
    console.error("Failed to rebuild task catalog", e);
  }
});

/** Manual admin-only rebuild. */
export const rebuildTaskCatalog = onCall(async (req) => {
  if (!req.auth?.token.admin) {
    throw new HttpsError("permission-denied", "Admin required");
  }
  const count = await rebuild();
  return { count };
});
