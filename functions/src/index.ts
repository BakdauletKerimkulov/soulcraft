import * as admin from 'firebase-admin'
import { setGlobalOptions } from 'firebase-functions/v2'

admin.initializeApp()

// Deploy all v2 functions to Mumbai — co-located with Firestore / Storage.
setGlobalOptions({ region: 'asia-south1' })

export { createCharacter } from './create-character'
export { completeTask } from './complete-task'
export { generateDailyTasks, scheduledGenerateTasks, scheduledExpireTasks } from './generate-daily-tasks'
export { createTask } from './create-task'
export { validateText } from './validate-text'
export { suggestHabits } from './suggest-habits'
export { activateHabit } from './activate-habit'
export { grantAdmin } from './grant-admin'
export { onUserCreate } from './on-user-create'
export { deleteAccount } from './on-user-delete'
export { onTaskWritten, rebuildTaskCatalog } from './rebuild-task-catalog'
