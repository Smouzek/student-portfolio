
const { Client } = require('pg');

async function initializeDatabase() {
  const client = new Client({
    connectionString: process.env.DATABASE_URL,
    ssl: process.env.NODE_ENV === 'production' ? { rejectUnauthorized: false } : false
  });

  try {
    await client.connect();
    console.log('Connected to PostgreSQL database');

    // Создание схемы базы данных ИрГУПС
    const schema = `
      -- Создание таблицы ролей пользователей
      CREATE TABLE IF NOT EXISTS "UserRoles" (
          "RoleID" SERIAL PRIMARY KEY,
          "RoleName" VARCHAR(50) NOT NULL
      );

      -- Создание таблицы пользователей
      CREATE TABLE IF NOT EXISTS "Users" (
          "UserID" SERIAL PRIMARY KEY,
          "FirstName" VARCHAR(50) NOT NULL,
          "LastName" VARCHAR(50) NOT NULL,
          "Email" VARCHAR(100) UNIQUE NOT NULL,
          "PasswordHash" VARCHAR(255),
          "Phone" VARCHAR(20),
          "RoleID" INTEGER REFERENCES "UserRoles"("RoleID"),
          "RegistrationDate" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      );

      -- Создание таблицы уровней достижений
      CREATE TABLE IF NOT EXISTS "Levels" (
          "ID_level" SERIAL PRIMARY KEY,
          "Name" VARCHAR(50) NOT NULL,
          "Description" TEXT
      );

      -- Создание таблицы типов достижений
      CREATE TABLE IF NOT EXISTS "TypesOfAchievements" (
          "ID_type" SERIAL PRIMARY KEY,
          "Name" VARCHAR(100) NOT NULL,
          "Description" TEXT
      );

      -- Создание таблицы достижений
      CREATE TABLE IF NOT EXISTS "Achievements" (
          "ID_achievement" SERIAL PRIMARY KEY,
          "Title" VARCHAR(255) NOT NULL,
          "Category" VARCHAR(50) NOT NULL,
          "Points" INTEGER NOT NULL,
          "Validity_period" VARCHAR(50),
          "Control_body" VARCHAR(100),
          "Level_id" INTEGER REFERENCES "Levels"("ID_level"),
          "Type_id" INTEGER REFERENCES "TypesOfAchievements"("ID_type")
      );

      -- Создание таблицы достижений пользователей
      CREATE TABLE IF NOT EXISTS "UserAchievements" (
          "ID_user_achievement" SERIAL PRIMARY KEY,
          "FK_user_id" INTEGER REFERENCES "Users"("UserID"),
          "FK_achievement_id" INTEGER REFERENCES "Achievements"("ID_achievement"),
          "Date_received" DATE NOT NULL,
          "Document_confirmation" TEXT,
          "Status" VARCHAR(50) DEFAULT 'Pending',
          "Points" INTEGER DEFAULT 0
      );

      -- Создание таблицы KPI
      CREATE TABLE IF NOT EXISTS "KPI" (
          "ID_kpi" SERIAL PRIMARY KEY,
          "FK_user_id" INTEGER REFERENCES "Users"("UserID"),
          "Total_points" INTEGER NOT NULL DEFAULT 0,
          "Semester_rating" INTEGER NOT NULL DEFAULT 0,
          "Academic_rating" INTEGER NOT NULL DEFAULT 0,
          "Scientific_rating" INTEGER NOT NULL DEFAULT 0,
          "Cultural_rating" INTEGER NOT NULL DEFAULT 0,
          "Sports_rating" INTEGER NOT NULL DEFAULT 0,
          "Social_rating" INTEGER NOT NULL DEFAULT 0,
          "Valid_from" DATE NOT NULL DEFAULT CURRENT_DATE,
          "Valid_to" DATE
      );

      -- Создание таблицы активностей
      CREATE TABLE IF NOT EXISTS "Activities" (
          "ActivityID" SERIAL PRIMARY KEY,
          "ActivityName" VARCHAR(100) NOT NULL,
          "Description" TEXT
      );

      -- Создание таблицы курсов
      CREATE TABLE IF NOT EXISTS "Courses" (
          "CourseID" SERIAL PRIMARY KEY,
          "CourseName" VARCHAR(100) NOT NULL,
          "Duration" INTEGER NOT NULL,
          "Description" TEXT
      );

      -- Создание таблицы компетенций
      CREATE TABLE IF NOT EXISTS "Competencies" (
          "CompetencyID" SERIAL PRIMARY KEY,
          "CompetencyName" VARCHAR(100) NOT NULL,
          "Description" TEXT
      );
    `;

    await client.query(schema);
    console.log('Database schema created successfully');

    // Вставка начальных данных
    const initialData = `
      -- Роли пользователей
      INSERT INTO "UserRoles" ("RoleName") VALUES 
      ('Студент'),
      ('Преподаватель'),
      ('Куратор'),
      ('Администратор'),
      ('Работодатель')
      ON CONFLICT DO NOTHING;

      -- Уровни достижений
      INSERT INTO "Levels" ("Name", "Description") VALUES 
      ('Международный', 'Международный уровень достижений'),
      ('Всероссийский', 'Всероссийский уровень достижений'),
      ('Региональный', 'Региональный уровень достижений'),
      ('Университетский', 'Уровень университета'),
      ('Внутривузовский', 'Внутривузовский уровень'),
      ('Городской', 'Городской уровень')
      ON CONFLICT DO NOTHING;

      -- Типы достижений
      INSERT INTO "TypesOfAchievements" ("Name", "Description") VALUES 
      ('Участие', 'Участие в мероприятии'),
      ('Призер', 'Призовое место'),
      ('Диплом', 'Дипломант'),
      ('Победитель', 'Победитель'),
      ('Спортивное', 'Спортивное достижение'),
      ('Творческое', 'Творческое достижение')
      ON CONFLICT DO NOTHING;

      -- Достижения
      INSERT INTO "Achievements" ("Title", "Category", "Points", "Level_id", "Type_id") VALUES 
      ('Победитель всероссийской олимпиады', 'Учебная', 15, 2, 4),
      ('Участие в международной конференции', 'Научная', 6, 1, 1),
      ('Призер регионального конкурса научных работ', 'Научная', 6, 3, 2),
      ('Сольное выступление на всероссийском уровне', 'Культурно-творческая', 15, 2, 6),
      ('Выполнение норм ГТО на золотой знак', 'Спортивная', 10, 6, 5),
      ('Руководство студенческим объединением', 'Общественная', 20, 6, 6)
      ON CONFLICT DO NOTHING;

      -- Тестовый пользователь
      INSERT INTO "Users" ("FirstName", "LastName", "Email", "RoleID") VALUES 
      ('Иван', 'Иванов', 'ivan@example.com', 1),
      ('Мария', 'Петрова', 'maria@example.com', 1),
      ('Алексей', 'Сидоров', 'alex@example.com', 1)
      ON CONFLICT (Email) DO NOTHING;

      -- Тестовые достижения пользователей
      INSERT INTO "UserAchievements" ("FK_user_id", "FK_achievement_id", "Date_received", "Status", "Points") VALUES 
      (1, 1, '2023-10-01', 'Approved', 15),
      (1, 2, '2023-09-15', 'Approved', 6),
      (2, 3, '2023-11-01', 'Pending', 6),
      (3, 4, '2023-08-20', 'Approved', 15)
      ON CONFLICT DO NOTHING;

      -- Тестовые KPI
      INSERT INTO "KPI" ("FK_user_id", "Total_points", "Academic_rating", "Scientific_rating", "Cultural_rating", "Sports_rating", "Social_rating") VALUES 
      (1, 21, 15, 6, 0, 0, 0),
      (2, 6, 0, 6, 0, 0, 0),
      (3, 15, 0, 0, 15, 0, 0)
      ON CONFLICT DO NOTHING;

      -- Активности
      INSERT INTO "Activities" ("ActivityName", "Description") VALUES 
      ('Научная конференция', 'Участие в научной конференции'),
      ('Спортивные соревнования', 'Участие в спортивных мероприятиях'),
      ('Творческий конкурс', 'Участие в творческих конкурсах'),
      ('Общественная работа', 'Участие в общественной деятельности')
      ON CONFLICT DO NOTHING;
    `;

    await client.query(initialData);
    console.log('Initial data inserted successfully');

  } catch (error) {
    console.error('Error initializing database:', error);
  } finally {
    await client.end();
  }
}

initializeDatabase();
