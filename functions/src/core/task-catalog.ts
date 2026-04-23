import * as admin from "firebase-admin";
import { TaskDoc } from "./task-schema";

const db = admin.firestore();

/**
 * Module-level cache for task catalog.
 *
 * CF instances keep this in memory across invocations.
 * Re-reads from Firestore only after TTL expires.
 *
 * Two storage layers:
 *   /tasks/{taskId}       — canonical source (admin CRUD)
 *   /taskCatalog/index    — denormalized aggregate (hot-path reads)
 *
 * `rebuildTaskCatalog` CF syncs the index on /tasks/* changes.
 */

interface CatalogIndex {
  version: number;
  updatedAt: admin.firestore.Timestamp;
  tasks: TaskDoc[];
}

let cached: { version: number; tasks: TaskDoc[]; loadedAt: number } | null = null;
const CACHE_TTL_MS = 5 * 60 * 1000; // 5 min

/**
 * Load the catalog. Cached per CF instance.
 * Falls back to scanning /tasks/ if index doesn't exist yet.
 */
export async function loadCatalog(): Promise<TaskDoc[]> {
  const now = Date.now();

  if (cached && now - cached.loadedAt < CACHE_TTL_MS) {
    return cached.tasks;
  }

  const snap = await db.collection("taskCatalog").doc("index").get();
  if (!snap.exists) {
    console.warn("taskCatalog/index missing, falling back to /tasks/ scan");
    const tasksSnap = await db.collection("tasks").get();
    const tasks = tasksSnap.docs.map(
      (d) => ({ ...d.data(), id: d.id } as TaskDoc)
    );
    cached = { version: 0, tasks, loadedAt: now };
    return tasks;
  }

  const data = snap.data() as CatalogIndex;
  cached = { version: data.version, tasks: data.tasks, loadedAt: now };
  return data.tasks;
}

export function invalidateCatalogCache(): void {
  cached = null;
}
