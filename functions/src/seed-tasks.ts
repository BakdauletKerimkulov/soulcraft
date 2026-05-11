import * as admin from "firebase-admin";
import { TaskDoc } from "./core/task-schema";

/**
 * Seed task catalog — run once to populate `/tasks` collection.
 * Usage: npx ts-node src/seed-tasks.ts
 */

const tasks: TaskDoc[] = [
  // ══ Здоровье ══
  {
    id: "health_steps",
    title: "Пройди 10 000 шагов",
    description: "Данные считываются из шагомера",
    icon: "🚶",
    category: "health",
    frequency: "daily",
    rewardCoins: 50,
    rewardExp: 30,
    verificationType: "passive",
    verificationLevel: "strict",
    checkpoints: [],
    sensorConfig: { metric: "steps", target: 10000 },
  },
  {
    id: "health_posture",
    title: "Выпрями спину",
    description: "Камера проверит твою осанку",
    icon: "🧍",
    category: "health",
    frequency: "daily",
    rewardCoins: 25,
    rewardExp: 15,
    verificationType: "camera",
    verificationLevel: "strict",
    checkpoints: [
      { id: "pose", type: "tap", atProgress: 1.0, prompt: "Подтверди, что ты выпрямил спину" },
    ],
    holdDuration: 10,
    useFrontCamera: true,
  },
  {
    id: "health_exercise",
    title: "Сделай 20 приседаний",
    description: "Камера отследит выполнение",
    icon: "💪",
    category: "health",
    frequency: "daily",
    rewardCoins: 30,
    rewardExp: 20,
    verificationType: "camera",
    verificationLevel: "enhanced",
    checkpoints: [
      { id: "confirm", type: "tap", atProgress: 1.0, prompt: "Упражнение выполнено?" },
    ],
    holdDuration: 60,
    useFrontCamera: true,
  },
  {
    id: "health_water",
    title: "Выпей 8 стаканов воды",
    description: "Дневная норма ~2 литра",
    icon: "💧",
    category: "health",
    frequency: "daily",
    rewardCoins: 10,
    rewardExp: 5,
    verificationType: "passive",
    verificationLevel: "basic",
    checkpoints: [],
    selfReportPrompt: "Выпей стакан воды",
    selfReportCooldown: 0,
    selfReportTarget: 8,
    selfReportTrustWeight: 0.3,
  },

  // ══ Фокус ══
  {
    id: "focus_meditation",
    title: "Медитация 10 минут",
    description: "Закрой глаза и следуй за дыханием",
    icon: "🧘",
    category: "focus",
    frequency: "daily",
    rewardCoins: 40,
    rewardExp: 25,
    verificationType: "passive",
    verificationLevel: "enhanced",
    durationSeconds: 600,
    maxBgSeconds: 10,
    maxBgExits: 1,
    hasAudio: true,
    checkpoints: [
      { id: "mid", type: "tap", atProgress: 0.5, prompt: "Нажми, чтобы продолжить" },
      { id: "end", type: "question", atProgress: 1.0, prompt: "Как ты себя чувствуешь после сессии?" },
    ],
  },
  {
    id: "focus_deep_work",
    title: "Глубокая работа 25 минут",
    description: "Работай без отвлечений",
    icon: "🎯",
    category: "focus",
    frequency: "daily",
    rewardCoins: 50,
    rewardExp: 30,
    verificationType: "passive",
    verificationLevel: "basic",
    durationSeconds: 1500,
    checkpoints: [
      { id: "end", type: "tap", atProgress: 1.0, prompt: "Сессия завершена. Подтверди выполнение." },
    ],
  },
  {
    id: "focus_breathing",
    title: "Дыхательная практика",
    description: "3 минуты глубокого дыхания",
    icon: "🌬️",
    category: "focus",
    frequency: "daily",
    rewardCoins: 20,
    rewardExp: 15,
    verificationType: "passive",
    verificationLevel: "basic",
    durationSeconds: 180,
    checkpoints: [
      { id: "breathe", type: "breathe", atProgress: 0.3, prompt: "Сделай глубокий вдох вместе с кругом" },
    ],
  },
  {
    id: "focus_reading",
    title: "Прочитай 10 страниц",
    description: "Читай и напиши краткий вывод",
    icon: "📖",
    category: "focus",
    frequency: "daily",
    rewardCoins: 40,
    rewardExp: 25,
    verificationType: "interaction",
    verificationLevel: "basic",
    durationSeconds: 600,
    trackAppFocus: true,
    checkpoints: [
      { id: "summary", type: "text", atProgress: 1.0, prompt: "Напиши одно предложение о том, что ты прочитал" },
    ],
  },

  // ══ Креативность ══
  {
    id: "creative_10_ideas",
    title: "Придумай 10 идей",
    description: "AI проверит уникальность и осмысленность",
    icon: "💡",
    category: "creativity",
    frequency: "daily",
    rewardCoins: 45,
    rewardExp: 30,
    verificationType: "interaction",
    verificationLevel: "enhanced",
    aiConfig: {
      systemPrompt:
        "Проверь список идей пользователя.\n\n" +
        "Принимай (valid=true), если:\n" +
        "• Примерно 10 различимых пунктов (допустимо 9–11)\n" +
        "• Каждый пункт из 3+ слов и выражает самостоятельную мысль\n" +
        "• Идеи отличаются по смыслу (не перефразы друг друга)\n" +
        "• Это осмысленные идеи, а не случайный набор слов\n\n" +
        "Отклоняй (valid=false), если:\n" +
        "• Меньше 8 пунктов\n" +
        "• Идеи-перифразы (например: «пойти в кино» и «сходить в кинотеатр»)\n" +
        "• Однословные пункты, «идея 1», «что-то», «не знаю»\n" +
        "• Бессмыслица, случайные символы, копипаст\n\n" +
        "feedback: 1–2 предложения. При отказе укажи конкретно что не так — " +
        "номер проблемного пункта или причину (дубли, мало пунктов, односложно).",
      minTextLength: 50,
      expectedItemCount: 10,
    },
    checkpoints: [
      { id: "ideas", type: "text", prompt: "Напиши 10 идей (каждую с новой строки)" },
    ],
  },
  {
    id: "creative_sketch",
    title: "Сделай набросок",
    description: "Нарисуй что-нибудь и сфотографируй",
    icon: "🎨",
    category: "creativity",
    frequency: "daily",
    rewardCoins: 35,
    rewardExp: 20,
    verificationType: "interaction",
    verificationLevel: "basic",
    requiresMedia: true,
    checkpoints: [
      { id: "photo", type: "photo", prompt: "Сфотографируй свой набросок" },
    ],
  },
  {
    id: "creative_reflection",
    title: "Рефлексия дня",
    description: "Запиши мысли о прошедшем дне",
    icon: "✍️",
    category: "creativity",
    frequency: "daily",
    rewardCoins: 35,
    rewardExp: 20,
    verificationType: "interaction",
    verificationLevel: "basic",
    aiConfig: {
      systemPrompt:
        "Проверь рефлексию пользователя о прошедшем дне.\n\n" +
        "Принимай, если:\n" +
        "• Есть конкретика: что произошло, что чувствовал, что заметил\n" +
        "• Не менее одной мысли или наблюдения\n" +
        "• Звучит как личная заметка\n\n" +
        "Отклоняй, если:\n" +
        "• Отписки: «всё хорошо», «нормально», «как всегда»\n" +
        "• Общие фразы без личного контекста\n" +
        "• Бессмыслица или случайный текст\n\n" +
        "feedback: 1–2 предложения. При отказе подскажи чего не хватает " +
        "(пример ситуации, ощущение, мысль).",
      minTextLength: 20,
    },
    checkpoints: [
      { id: "reflect", type: "text", prompt: "Запиши мысли о прошедшем дне" },
    ],
  },

  // ══ Коммуникация ══
  {
    id: "comm_write_message",
    title: "Напиши человеку",
    description: "Напиши кому-то важное сообщение",
    icon: "💬",
    category: "communication",
    frequency: "daily",
    rewardCoins: 50,
    rewardExp: 30,
    verificationType: "interaction",
    verificationLevel: "enhanced",
    requiresMedia: true,
    aiConfig: {
      systemPrompt:
        "Пользователь должен был написать кому-то личное сообщение. " +
        "Проверь отчёт о реальном общении.\n\n" +
        "Принимай, если:\n" +
        "• Указан получатель (мама, друг, коллега и т.п.)\n" +
        "• Описан контекст или тема сообщения\n" +
        "• Звучит как реальный эпизод общения\n\n" +
        "Отклоняй, если:\n" +
        "• Нет получателя или только «кому-то», «другу»\n" +
        "• Тема слишком общая: «поговорил», «спросил», «написал что-то»\n" +
        "• Противоречия или признаки выдумки\n" +
        "• Штампы без конкретики\n\n" +
        "feedback: 1–2 предложения. При отказе скажи чего не хватает — " +
        "получатель, тема, детали.",
      minTextLength: 15,
      askFollowUp: true,
    },
    checkpoints: [
      { id: "report", type: "text", prompt: "Кому ты написал и о чём?" },
      { id: "proof", type: "photo", prompt: "Прикрепи скриншот (необязательно)" },
    ],
  },

  // ══ Семейные ценности ══
  {
    id: "family_gratitude",
    title: "Благодарность",
    description: "Скажи кому-то спасибо",
    icon: "❤️",
    category: "family",
    frequency: "daily",
    rewardCoins: 30,
    rewardExp: 20,
    verificationType: "interaction",
    verificationLevel: "basic",
    aiConfig: {
      systemPrompt:
        "Проверь благодарность пользователя.\n\n" +
        "Принимай, если:\n" +
        "• Указан конкретный человек\n" +
        "• Объяснено за что: ситуация, поступок, качество\n" +
        "• Звучит как личное чувство\n\n" +
        "Отклоняй, если:\n" +
        "• Не указан человек или обобщение («всем»)\n" +
        "• Нет причины благодарности\n" +
        "• Общие фразы без конкретики\n\n" +
        "feedback: 1–2 предложения. При отказе подскажи чего не хватает.",
      minTextLength: 15,
    },
    checkpoints: [
      { id: "gratitude", type: "text", prompt: "Напиши, кому и за что ты благодарен" },
    ],
  },

  // ══ Привычки ══
  {
    id: "habit_meditation",
    title: "Ежедневная медитация",
    description: "",
    icon: "🧘",
    category: "focus",
    frequency: "habit",
    habitTarget: 21,
    rewardCoins: 25,
    rewardExp: 20,
    verificationType: "passive",
    verificationLevel: "enhanced",
    durationSeconds: 600,
    maxBgSeconds: 10,
    maxBgExits: 1,
    hasAudio: true,
    checkpoints: [
      { id: "mid", type: "tap", atProgress: 0.5, prompt: "Нажми, чтобы продолжить" },
      { id: "end", type: "question", atProgress: 1.0, prompt: "Как ты себя чувствуешь после сессии?" },
    ],
  },
  {
    id: "habit_exercise",
    title: "Утренняя зарядка",
    description: "",
    icon: "🏃",
    category: "health",
    frequency: "habit",
    habitTarget: 30,
    rewardCoins: 25,
    rewardExp: 20,
    verificationType: "camera",
    verificationLevel: "enhanced",
    holdDuration: 60,
    useFrontCamera: true,
    checkpoints: [
      { id: "confirm", type: "tap", atProgress: 1.0, prompt: "Упражнение выполнено?" },
    ],
  },
  {
    id: "habit_reading",
    title: "Чтение перед сном",
    description: "",
    icon: "📚",
    category: "focus",
    frequency: "habit",
    habitTarget: 21,
    rewardCoins: 25,
    rewardExp: 20,
    verificationType: "interaction",
    verificationLevel: "basic",
    durationSeconds: 600,
    trackAppFocus: true,
    checkpoints: [
      { id: "summary", type: "text", atProgress: 1.0, prompt: "Напиши одно предложение о том, что ты прочитал" },
    ],
  },
  {
    id: "habit_water",
    title: "Пить воду",
    description: "8 стаканов в день",
    icon: "💧",
    category: "health",
    frequency: "habit",
    habitTarget: 30,
    rewardCoins: 10,
    rewardExp: 5,
    verificationType: "passive",
    verificationLevel: "basic",
    checkpoints: [],
    selfReportPrompt: "Выпей стакан воды",
    selfReportCooldown: 0,
    selfReportTarget: 8,
    selfReportTrustWeight: 0.3,
  },
  {
    id: "habit_gratitude",
    title: "Дневник благодарности",
    description: "Запиши 3 вещи за которые благодарен",
    icon: "🙏",
    category: "family",
    frequency: "habit",
    habitTarget: 21,
    rewardCoins: 20,
    rewardExp: 15,
    verificationType: "interaction",
    verificationLevel: "basic",
    aiConfig: {
      systemPrompt:
        "Проверь список благодарностей пользователя (минимум 3 пункта).\n\n" +
        "Принимай, если:\n" +
        "• Не менее 3 различимых пунктов\n" +
        "• Каждый — конкретная благодарность (кому и за что или за что-то конкретное)\n" +
        "• Пункты отличаются по смыслу\n\n" +
        "Отклоняй, если:\n" +
        "• Меньше 3 пунктов\n" +
        "• Бессмысленные однословные записи («всё», «жизнь»)\n" +
        "• Повторы по смыслу\n" +
        "• Копипаст или случайный текст\n\n" +
        "feedback: 1–2 предложения. При отказе скажи что нужно добавить.",
      minTextLength: 20,
      expectedItemCount: 3,
    },
    checkpoints: [
      { id: "gratitude", type: "text", prompt: "За что ты благодарен сегодня? (минимум 3 пункта)" },
    ],
  },
  {
    id: "habit_breathing",
    title: "Дыхательная практика",
    description: "3 минуты осознанного дыхания",
    icon: "🌬️",
    category: "focus",
    frequency: "habit",
    habitTarget: 21,
    rewardCoins: 15,
    rewardExp: 10,
    verificationType: "passive",
    verificationLevel: "basic",
    durationSeconds: 180,
    checkpoints: [
      { id: "breathe", type: "breathe", atProgress: 0.3, prompt: "Сделай глубокий вдох вместе с кругом" },
    ],
  },
  {
    id: "habit_reflection",
    title: "Вечерняя рефлексия",
    description: "Запиши мысли о прошедшем дне",
    icon: "✍️",
    category: "creativity",
    frequency: "habit",
    habitTarget: 21,
    rewardCoins: 20,
    rewardExp: 15,
    verificationType: "interaction",
    verificationLevel: "basic",
    aiConfig: {
      systemPrompt:
        "Проверь рефлексию пользователя о прошедшем дне.\n\n" +
        "Принимай, если:\n" +
        "• Есть конкретика: что произошло, что чувствовал, что заметил\n" +
        "• Не менее одной мысли или наблюдения\n" +
        "• Звучит как личная заметка\n\n" +
        "Отклоняй, если:\n" +
        "• Отписки: «всё хорошо», «нормально», «как всегда»\n" +
        "• Общие фразы без личного контекста\n" +
        "• Бессмыслица или случайный текст\n\n" +
        "feedback: 1–2 предложения. При отказе подскажи чего не хватает " +
        "(пример ситуации, ощущение, мысль).",
      minTextLength: 20,
    },
    checkpoints: [
      { id: "reflect", type: "text", prompt: "Запиши мысли о прошедшем дне" },
    ],
  },
  {
    id: "habit_steps",
    title: "10 000 шагов",
    description: "Ежедневная норма движения",
    icon: "🚶",
    category: "health",
    frequency: "habit",
    habitTarget: 30,
    rewardCoins: 30,
    rewardExp: 20,
    verificationType: "passive",
    verificationLevel: "strict",
    checkpoints: [],
    sensorConfig: { metric: "steps", target: 10000 },
  },
  {
    id: "habit_message",
    title: "Написать близкому",
    description: "Напиши кому-то важное сообщение",
    icon: "💬",
    category: "communication",
    frequency: "habit",
    habitTarget: 21,
    rewardCoins: 20,
    rewardExp: 15,
    verificationType: "interaction",
    verificationLevel: "enhanced",
    requiresMedia: true,
    aiConfig: {
      systemPrompt:
        "Пользователь должен был написать кому-то личное сообщение. " +
        "Проверь отчёт о реальном общении.\n\n" +
        "Принимай, если:\n" +
        "• Указан получатель (мама, друг, коллега и т.п.)\n" +
        "• Описан контекст или тема сообщения\n" +
        "• Звучит как реальный эпизод общения\n\n" +
        "Отклоняй, если:\n" +
        "• Нет получателя или только «кому-то», «другу»\n" +
        "• Тема слишком общая: «поговорил», «спросил», «написал что-то»\n" +
        "• Штампы без конкретики\n\n" +
        "feedback: 1–2 предложения. При отказе скажи чего не хватает — " +
        "получатель, тема, детали.",
      minTextLength: 15,
    },
    checkpoints: [
      { id: "report", type: "text", prompt: "Кому ты написал и о чём?" },
    ],
  },
  {
    id: "habit_focus",
    title: "Глубокая работа",
    description: "25 минут без отвлечений",
    icon: "🎯",
    category: "focus",
    frequency: "habit",
    habitTarget: 30,
    rewardCoins: 30,
    rewardExp: 25,
    verificationType: "passive",
    verificationLevel: "basic",
    durationSeconds: 1500,
    checkpoints: [
      { id: "end", type: "tap", atProgress: 1.0, prompt: "Сессия завершена. Подтверди выполнение." },
    ],
  },

  // ══ Weekly ══
  {
    id: "weekly_deep_work",
    title: "Глубокая работа 30 минут",
    description: "Сфокусируйся на самой важной задаче недели",
    icon: "⚡",
    category: "focus",
    frequency: "weekly",
    rewardCoins: 150,
    rewardExp: 80,
    verificationType: "hybrid",
    verificationLevel: "strict",
    durationSeconds: 1800,
    maxBgSeconds: 10,
    maxBgExits: 1,
    checkpoints: [
      { id: "mid_tap", type: "tap", atProgress: 0.33, prompt: "Продолжаешь?" },
      { id: "mid_breathe", type: "breathe", atProgress: 0.66, prompt: "Сделай паузу и глубокий вдох" },
      { id: "final_q", type: "question", atProgress: 1.0, prompt: "Чего ты достиг за эту сессию?" },
    ],
  },
];

async function seed() {
  if (!admin.apps.length) {
    admin.initializeApp();
  }
  const db = admin.firestore();
  const batch = db.batch();

  for (const task of tasks) {
    batch.set(db.collection("tasks").doc(task.id), task);
  }

  await batch.commit();
  console.log(`Seeded ${tasks.length} tasks`);
}

seed().catch(console.error);
