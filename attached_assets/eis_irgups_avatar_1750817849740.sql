-- Adminer 4.8.1 MySQL 8.0.42-0ubuntu0.20.04.1 dump

SET NAMES utf8;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

SET NAMES utf8mb4;

DROP TABLE IF EXISTS `Achievements`;
CREATE TABLE `Achievements` (
  `ID_achievement` int NOT NULL COMMENT 'Уникальный идентификатор достижения.',
  `Title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Название достижения (например, "Победитель всероссийской олимпиады").',
  `Category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Категория достижения (учебная, научная, культурно-творческая и т.д.).',
  `Points` int NOT NULL COMMENT 'Количество баллов, начисляемых за достижение.',
  `Validity_period` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Срок действия достижения (например, "1 год", "Бессрочно").',
  `Control_body` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Организация или лицо, ответственное за подтверждение достижения (например, "Деканат", "УНИР").',
  `Level_id` int NOT NULL COMMENT 'Идентификатор уровня достижения (связан с таблицей Levels).',
  `Type_id` int NOT NULL COMMENT 'Идентификатор типа достижения (связан с таблицей TypesOfAchievements).',
  PRIMARY KEY (`ID_achievement`),
  KEY `Level_id` (`Level_id`),
  KEY `Type_id` (`Type_id`),
  CONSTRAINT `Achievements_ibfk_1` FOREIGN KEY (`Level_id`) REFERENCES `Levels` (`ID_level`),
  CONSTRAINT `Achievements_ibfk_2` FOREIGN KEY (`Type_id`) REFERENCES `TypesOfAchievements` (`ID_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица достижений, содержащая информацию о типах достижений, баллах, сроках действия и контролирующих органах.';

INSERT INTO `Achievements` (`ID_achievement`, `Title`, `Category`, `Points`, `Validity_period`, `Control_body`, `Level_id`, `Type_id`) VALUES
(1,	'Победитель всероссийской олимпиады',	'Учебная',	15,	'1 год',	'Декан',	2,	4),
(2,	'Участие в международной конференции',	'Научная',	6,	'1 год',	'УНИР',	1,	1),
(3,	'Призер регионального конкурса научных работ',	'Научная',	6,	'1 год',	'УНИР',	4,	2),
(4,	'Сольное выступление на всероссийском уровне',	'Культурно-творческая',	15,	'1 год',	'ЦТиКМР',	2,	6),
(5,	'Выполнение норм ГТО на золотой знак',	'Спортивная',	10,	'1 год',	'Зав. каф. ФКиС',	6,	5),
(6,	'Руководство студенческим объединением',	'Общественная',	20,	'1 год',	'Заместитель декана по воспитательной работе',	6,	6);

DROP TABLE IF EXISTS `Activities`;
CREATE TABLE `Activities` (
  `ActivityID` int NOT NULL COMMENT 'Уникальный идентификатор активности.',
  `ActivityName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование активности.',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Описание активности.',
  PRIMARY KEY (`ActivityID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица активностей, в которых могут участвовать пользователи (проекты, конференции).';

INSERT INTO `Activities` (`ActivityID`, `ActivityName`, `Description`) VALUES
(1301,	'Проект по разработке ПО',	'Разработка приложения для управления задачами'),
(1302,	'Научная конференция',	'Участие в студенческой научной конференции');

DROP TABLE IF EXISTS `ActivityDescriptions`;
CREATE TABLE `ActivityDescriptions` (
  `ActivityID` int NOT NULL COMMENT 'Уникальный идентификатор активности.',
  `ActivityName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Название активности (например, "Всероссийская научная конференция").',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Описание активности.',
  `StartDate` date DEFAULT NULL COMMENT 'Дата начала активности.',
  `EndDate` date DEFAULT NULL COMMENT 'Дата окончания активности.',
  `LevelID` int DEFAULT NULL COMMENT 'Идентификатор уровня активности (связан с таблицей Levels).',
  `TypeID` int DEFAULT NULL COMMENT 'Идентификатор типа активности (связан с таблицей TypesOfAchievements).',
  PRIMARY KEY (`ActivityID`),
  KEY `LevelID` (`LevelID`),
  KEY `TypeID` (`TypeID`),
  CONSTRAINT `ActivityDescriptions_ibfk_1` FOREIGN KEY (`LevelID`) REFERENCES `Levels` (`ID_level`),
  CONSTRAINT `ActivityDescriptions_ibfk_2` FOREIGN KEY (`TypeID`) REFERENCES `TypesOfAchievements` (`ID_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица описаний активностей, таких как проекты, конференции, соревнования и т.д.';

INSERT INTO `ActivityDescriptions` (`ActivityID`, `ActivityName`, `Description`, `StartDate`, `EndDate`, `LevelID`, `TypeID`) VALUES
(1,	'Всероссийская научная конференция',	'Конференция по информационным технологиям',	'2023-09-01',	'2023-09-03',	2,	1),
(2,	'Международный конкурс программных модулей',	'Конкурс разработчиков ПО',	'2023-10-15',	'2023-10-20',	1,	4),
(3,	'Региональный фестиваль творчества',	'Фестиваль культурно-творческих коллективов',	'2023-11-10',	'2023-11-12',	4,	6),
(4,	'Городской марафон ГТО',	'Спортивное мероприятие по выполнению нормативов ГТО',	'2023-08-25',	'2023-08-26',	5,	5),
(5,	'Внутривузовский семинар',	'Семинар для студентов по теме \"Цифровые технологии\"',	'2023-07-15',	'2023-07-15',	6,	1);

DROP TABLE IF EXISTS `AssessmentData`;
CREATE TABLE `AssessmentData` (
  `AssessmentID` int NOT NULL COMMENT 'Уникальный идентификатор записи оценки.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `TypeID` int NOT NULL COMMENT 'Идентификатор типа оценки (связан с таблицей AssessmentTypes).',
  `ScoreValue` float NOT NULL COMMENT 'Балл или оценка за выполненную работу.',
  `Feedback` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Комментарий к оценке.',
  `Timestamp` datetime NOT NULL COMMENT 'Время выставления оценки.',
  PRIMARY KEY (`AssessmentID`),
  KEY `UserID` (`UserID`),
  KEY `TypeID` (`TypeID`),
  CONSTRAINT `AssessmentData_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `AssessmentData_ibfk_2` FOREIGN KEY (`TypeID`) REFERENCES `AssessmentTypes` (`TypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица данных об оценках пользователей за выполненные задания.';

INSERT INTO `AssessmentData` (`AssessmentID`, `UserID`, `TypeID`, `ScoreValue`, `Feedback`, `Timestamp`) VALUES
(1601,	101,	1501,	92,	'Отличная работа!',	'2023-10-09 14:00:00'),
(1602,	102,	1502,	88,	'Хорошее понимание материала',	'2023-10-10 15:00:00');

DROP TABLE IF EXISTS `AssessmentTypes`;
CREATE TABLE `AssessmentTypes` (
  `TypeID` int NOT NULL COMMENT 'Уникальный идентификатор типа оценки.',
  `TypeName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование типа оценки.',
  PRIMARY KEY (`TypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица типов оценок (например, экзамен, контрольная работа).';

INSERT INTO `AssessmentTypes` (`TypeID`, `TypeName`) VALUES
(1501,	'Экзамен'),
(1502,	'Контрольная работа');

DROP TABLE IF EXISTS `Competencies`;
CREATE TABLE `Competencies` (
  `CompetencyID` int NOT NULL COMMENT 'Уникальный идентификатор компетенции.',
  `CompetencyName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование компетенции.',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Описание компетенции.',
  PRIMARY KEY (`CompetencyID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица компетенций, которые оцениваются в процессе диагностики.';

INSERT INTO `Competencies` (`CompetencyID`, `CompetencyName`, `Description`) VALUES
(401,	'Программирование',	'Навыки разработки ПО'),
(402,	'Аналитическое мышление',	'Умение решать сложные задачи');

DROP TABLE IF EXISTS `Courses`;
CREATE TABLE `Courses` (
  `CourseID` int NOT NULL COMMENT 'Уникальный идентификатор курса.',
  `CourseName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование курса.',
  `Duration` int NOT NULL COMMENT 'Продолжительность курса в неделях.',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Описание содержания курса.',
  PRIMARY KEY (`CourseID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица образовательных курсов университета.';

INSERT INTO `Courses` (`CourseID`, `CourseName`, `Duration`, `Description`) VALUES
(801,	'Введение в программирование',	12,	'Основы программирования на Python'),
(802,	'Математика',	16,	'Высшая математика для студентов технических специальностей');

DROP TABLE IF EXISTS `CuratorActions`;
CREATE TABLE `CuratorActions` (
  `ActionID` int NOT NULL COMMENT 'Уникальный идентификатор действия.',
  `CuratorID` int NOT NULL COMMENT 'Идентификатор куратора (связан с таблицей Users).',
  `UserID` int NOT NULL COMMENT 'Идентификатор студента (связан с таблицей Users).',
  `ActionType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Тип действия (например, "Корректировка траектории", "Отправка уведомления").',
  `Timestamp` datetime NOT NULL COMMENT 'Время действия.',
  PRIMARY KEY (`ActionID`),
  KEY `CuratorID` (`CuratorID`),
  KEY `UserID` (`UserID`),
  CONSTRAINT `CuratorActions_ibfk_1` FOREIGN KEY (`CuratorID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `CuratorActions_ibfk_2` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица действий кураторов по управлению траекториями студентов.';

INSERT INTO `CuratorActions` (`ActionID`, `CuratorID`, `UserID`, `ActionType`, `Timestamp`) VALUES
(2201,	104,	101,	'Корректировка траектории',	'2023-10-16 14:00:00');

DROP TABLE IF EXISTS `DiagnosticData`;
CREATE TABLE `DiagnosticData` (
  `DiagnosticID` int NOT NULL COMMENT 'Уникальный идентификатор записи диагностики.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `ToolID` int NOT NULL COMMENT 'Идентификатор diagnostic tool (связан с таблицей DiagnosticTools).',
  `CompetencyID` int NOT NULL COMMENT 'Идентификатор компетенции (связан с таблицей Competencies).',
  `ResultValue` float NOT NULL COMMENT 'Значение результата диагностики (например, балл или оценка).',
  `Timestamp` datetime NOT NULL COMMENT 'Время проведения диагностического исследования.',
  PRIMARY KEY (`DiagnosticID`),
  KEY `UserID` (`UserID`),
  KEY `ToolID` (`ToolID`),
  KEY `CompetencyID` (`CompetencyID`),
  CONSTRAINT `DiagnosticData_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `DiagnosticData_ibfk_2` FOREIGN KEY (`ToolID`) REFERENCES `DiagnosticTools` (`ToolID`),
  CONSTRAINT `DiagnosticData_ibfk_3` FOREIGN KEY (`CompetencyID`) REFERENCES `Competencies` (`CompetencyID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица результатов диагностических исследований компетенций пользователей.';

INSERT INTO `DiagnosticData` (`DiagnosticID`, `UserID`, `ToolID`, `CompetencyID`, `ResultValue`, `Timestamp`) VALUES
(501,	101,	301,	401,	85,	'2023-10-01 10:00:00'),
(502,	102,	301,	401,	90,	'2023-10-01 10:15:00'),
(503,	101,	302,	402,	75,	'2023-10-02 09:00:00');

DROP TABLE IF EXISTS `DiagnosticTools`;
CREATE TABLE `DiagnosticTools` (
  `ToolID` int NOT NULL COMMENT 'Уникальный идентификатор diagnostic tool.',
  `ToolName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование diagnostic tool.',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Описание инструмента диагностики.',
  PRIMARY KEY (`ToolID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица diagnostic tools (методики диагностики компетенций и навыков).';

INSERT INTO `DiagnosticTools` (`ToolID`, `ToolName`, `Description`) VALUES
(301,	'Тест по программированию',	'Оценка навыков программирования'),
(302,	'Анкета личностных качеств',	'Оценка лидерских качеств');

DROP TABLE IF EXISTS `EducationalContent`;
CREATE TABLE `EducationalContent` (
  `ContentID` int NOT NULL COMMENT 'Уникальный идентификатор контента.',
  `CourseID` int NOT NULL COMMENT 'Идентификатор курса (связан с таблицей Courses).',
  `ModuleID` int NOT NULL COMMENT 'Идентификатор модуля (связан с таблицей Modules).',
  `Title` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование материала.',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Описание материала.',
  `CreationDate` datetime NOT NULL COMMENT 'Дата создания материала.',
  PRIMARY KEY (`ContentID`),
  KEY `CourseID` (`CourseID`),
  KEY `ModuleID` (`ModuleID`),
  CONSTRAINT `EducationalContent_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `Courses` (`CourseID`),
  CONSTRAINT `EducationalContent_ibfk_2` FOREIGN KEY (`ModuleID`) REFERENCES `Modules` (`ModuleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица образовательного контента (материалы, лекции, задания).';

INSERT INTO `EducationalContent` (`ContentID`, `CourseID`, `ModuleID`, `Title`, `Description`, `CreationDate`) VALUES
(1001,	801,	901,	'Лекция 1: Введение в Python',	'Первая лекция по основам Python',	'2023-09-01 00:00:00'),
(1002,	802,	902,	'Лекция 2: Матрицы',	'Изучение операций с матрицами',	'2023-09-05 00:00:00');

DROP TABLE IF EXISTS `Employers`;
CREATE TABLE `Employers` (
  `EmployerID` int NOT NULL COMMENT 'Уникальный идентификатор работодателя.',
  `CompanyName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Название компании-работодателя.',
  `ContactInfo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Контактная информация компании.',
  `RoleID` int NOT NULL COMMENT 'Роль работодателя (связана с таблицей UserRoles).',
  PRIMARY KEY (`EmployerID`),
  KEY `RoleID` (`RoleID`),
  CONSTRAINT `Employers_ibfk_1` FOREIGN KEY (`RoleID`) REFERENCES `UserRoles` (`RoleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица работодателей, которые взаимодействуют с системой через приглашения на стажировки и проекты.';

INSERT INTO `Employers` (`EmployerID`, `CompanyName`, `ContactInfo`, `RoleID`) VALUES
(201,	'ТехноЛаб',	'info@techlab.com',	4),
(202,	'ИнноваТек',	'hr@innovatech.com',	4);

DROP TABLE IF EXISTS `ExperienceData`;
CREATE TABLE `ExperienceData` (
  `ExperienceID` int NOT NULL COMMENT 'Уникальный идентификатор записи опыта.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `ActivityID` int NOT NULL COMMENT 'Идентификатор активности (связан с таблицей Activities).',
  `Goal` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Цель участия в активности.',
  `Task` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Задачи, поставленные перед пользователем.',
  `Criteria` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Критерии оценки результата.',
  `Outcome` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Результат участия в активности.',
  `Timestamp` datetime NOT NULL COMMENT 'Время завершения активности.',
  PRIMARY KEY (`ExperienceID`),
  KEY `UserID` (`UserID`),
  KEY `ActivityID` (`ActivityID`),
  CONSTRAINT `ExperienceData_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `ExperienceData_ibfk_2` FOREIGN KEY (`ActivityID`) REFERENCES `Activities` (`ActivityID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица данных об образовательном опыте пользователей.';

INSERT INTO `ExperienceData` (`ExperienceID`, `UserID`, `ActivityID`, `Goal`, `Task`, `Criteria`, `Outcome`, `Timestamp`) VALUES
(1401,	101,	1301,	'Разработать MVP',	'Создание прототипа приложения',	'Функциональность и качество кода',	'Успешно завершено',	'2023-10-07 16:00:00'),
(1402,	102,	1302,	'Подготовить доклад',	'Написание статьи и презентации',	'Оригинальность и глубина исследования',	'Получил положительную оценку',	'2023-10-08 10:00:00');

DROP TABLE IF EXISTS `Intentions`;
CREATE TABLE `Intentions` (
  `IntentionID` int NOT NULL COMMENT 'Уникальный идентификатор намерения.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `CategoryID` int NOT NULL COMMENT 'Идентификатор категории намерения (связан с таблицей PreferenceCategories).',
  `Source` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Источник намерения (например, "Студент", "Куратор", "Работодатель").',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Описание намерения или рекомендации.',
  `Timestamp` datetime NOT NULL COMMENT 'Время создания намерения.',
  PRIMARY KEY (`IntentionID`),
  KEY `UserID` (`UserID`),
  KEY `CategoryID` (`CategoryID`),
  CONSTRAINT `Intentions_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `Intentions_ibfk_2` FOREIGN KEY (`CategoryID`) REFERENCES `PreferenceCategories` (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица намерений и рекомендаций для пользователей системы.';

INSERT INTO `Intentions` (`IntentionID`, `UserID`, `CategoryID`, `Source`, `Description`, `Timestamp`) VALUES
(701,	101,	601,	'Студент',	'Хочу выбрать курс по машинному обучению',	'2023-10-03 14:00:00'),
(702,	102,	602,	'Работодатель',	'Приглашение на стажировку в ТехноЛаб',	'2023-10-04 15:00:00');

DROP TABLE IF EXISTS `Interactions`;
CREATE TABLE `Interactions` (
  `InteractionID` int NOT NULL COMMENT 'Уникальный идентификатор взаимодействия.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `ContentID` int NOT NULL COMMENT 'Идентификатор контента (связан с таблицей EducationalContent).',
  `ActionType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Тип взаимодействия (например, "Просмотр", "Комментарий").',
  `Timestamp` datetime NOT NULL COMMENT 'Время взаимодействия.',
  PRIMARY KEY (`InteractionID`),
  KEY `UserID` (`UserID`),
  KEY `ContentID` (`ContentID`),
  CONSTRAINT `Interactions_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `Interactions_ibfk_2` FOREIGN KEY (`ContentID`) REFERENCES `EducationalContent` (`ContentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица взаимодействий пользователей с образовательным контентом.';

INSERT INTO `Interactions` (`InteractionID`, `UserID`, `ContentID`, `ActionType`, `Timestamp`) VALUES
(1201,	101,	1001,	'Просмотр материала',	'2023-10-05 11:00:00'),
(1202,	102,	1002,	'Добавление комментария',	'2023-10-06 13:00:00');

DROP TABLE IF EXISTS `KPI`;
CREATE TABLE `KPI` (
  `ID_kpi` int NOT NULL COMMENT 'Уникальный идентификатор записи KPI.',
  `FK_user_id` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `Total_points` int NOT NULL COMMENT 'Общий рейтинг пользователя, рассчитываемый как сумма всех баллов за достижения.',
  `Semester_rating` int NOT NULL COMMENT 'Рейтинг пользователя за текущий семестр.',
  `Academic_rating` int NOT NULL COMMENT 'Рейтинг пользователя по учебной деятельности.',
  `Scientific_rating` int NOT NULL COMMENT 'Рейтинг пользователя по научной деятельности.',
  `Cultural_rating` int NOT NULL COMMENT 'Рейтинг пользователя по культурно-творческой деятельности.',
  `Sports_rating` int NOT NULL COMMENT 'Рейтинг пользователя по спортивной деятельности.',
  `Social_rating` int NOT NULL COMMENT 'Рейтинг пользователя по общественной деятельности.',
  `Valid_from` date NOT NULL COMMENT 'Дата начала действия KPI.',
  `Valid_to` date DEFAULT NULL COMMENT 'Дата окончания действия KPI (может быть NULL для бессрочных записей).',
  PRIMARY KEY (`ID_kpi`),
  KEY `FK_user_id` (`FK_user_id`),
  CONSTRAINT `KPI_ibfk_1` FOREIGN KEY (`FK_user_id`) REFERENCES `Users` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица ключевых показателей эффективности (KPI), содержащая агрегированные данные о рейтингах пользователей.';

INSERT INTO `KPI` (`ID_kpi`, `FK_user_id`, `Total_points`, `Semester_rating`, `Academic_rating`, `Scientific_rating`, `Cultural_rating`, `Sports_rating`, `Social_rating`, `Valid_from`, `Valid_to`) VALUES
(1,	101,	100,	50,	40,	20,	15,	10,	15,	'2023-09-01',	NULL),
(2,	102,	85,	45,	30,	15,	10,	20,	10,	'2023-09-01',	NULL),
(3,	103,	120,	60,	50,	30,	20,	10,	10,	'2023-09-01',	NULL);

DROP TABLE IF EXISTS `Levels`;
CREATE TABLE `Levels` (
  `ID_level` int NOT NULL COMMENT 'Уникальный идентификатор уровня достижения.',
  `Name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование уровня достижения (например, "международный", "всероссийский").',
  PRIMARY KEY (`ID_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица уровней достижений, таких как международный, всероссийский, региональный и т.д.';

INSERT INTO `Levels` (`ID_level`, `Name`) VALUES
(1,	'международный'),
(2,	'всероссийский'),
(3,	'ведомственный'),
(4,	'региональный'),
(5,	'городской'),
(6,	'внутривузовский');

DROP TABLE IF EXISTS `Modules`;
CREATE TABLE `Modules` (
  `ModuleID` int NOT NULL COMMENT 'Уникальный идентификатор модуля.',
  `ModuleName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование модуля.',
  `CourseID` int NOT NULL COMMENT 'Идентификатор курса (связан с таблицей Courses).',
  PRIMARY KEY (`ModuleID`),
  KEY `CourseID` (`CourseID`),
  CONSTRAINT `Modules_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `Courses` (`CourseID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица модулей, входящих в состав курсов.';

INSERT INTO `Modules` (`ModuleID`, `ModuleName`, `CourseID`) VALUES
(901,	'Основы Python',	801),
(902,	'Линейная алгебра',	802);

DROP TABLE IF EXISTS `ParticipationData`;
CREATE TABLE `ParticipationData` (
  `ParticipationID` int NOT NULL COMMENT 'Уникальный идентификатор записи участия.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `ActivityID` int NOT NULL COMMENT 'Идентификатор активности (связан с таблицей Activities).',
  `Role` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Роль пользователя в активности (например, "Участник", "Организатор").',
  `Contribution` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Вклад пользователя в активность.',
  `EmployerID` int DEFAULT NULL COMMENT 'Идентификатор работодателя, если активность организована им.',
  `Timestamp` datetime NOT NULL COMMENT 'Время участия в активности.',
  PRIMARY KEY (`ParticipationID`),
  KEY `UserID` (`UserID`),
  KEY `ActivityID` (`ActivityID`),
  KEY `EmployerID` (`EmployerID`),
  CONSTRAINT `ParticipationData_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `ParticipationData_ibfk_2` FOREIGN KEY (`ActivityID`) REFERENCES `Activities` (`ActivityID`),
  CONSTRAINT `ParticipationData_ibfk_3` FOREIGN KEY (`EmployerID`) REFERENCES `Employers` (`EmployerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица данных о участии пользователей в различных активностях.';

INSERT INTO `ParticipationData` (`ParticipationID`, `UserID`, `ActivityID`, `Role`, `Contribution`, `EmployerID`, `Timestamp`) VALUES
(1901,	101,	1301,	'Участник',	'Разработал модуль аутентификации',	201,	'2023-10-13 10:00:00'),
(1902,	102,	1302,	'Докладчик',	'Выступил с докладом',	NULL,	'2023-10-14 11:00:00');

DROP TABLE IF EXISTS `PartnerRequests`;
CREATE TABLE `PartnerRequests` (
  `RequestID` int NOT NULL COMMENT 'Уникальный идентификатор запроса.',
  `PartnerID` int NOT NULL COMMENT 'Идентификатор партнера (связан с таблицей Employers).',
  `Competencies` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Требуемые компетенции для запроса.',
  `Deadline` datetime NOT NULL COMMENT 'Срок реализации запроса.',
  `Status` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Статус запроса (например, "В работе", "Завершено").',
  `Timestamp` datetime NOT NULL COMMENT 'Время создания запроса.',
  PRIMARY KEY (`RequestID`),
  KEY `PartnerID` (`PartnerID`),
  CONSTRAINT `PartnerRequests_ibfk_1` FOREIGN KEY (`PartnerID`) REFERENCES `Employers` (`EmployerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица запросов от партнеров universities (работодателей) для подготовки специалистов.';

INSERT INTO `PartnerRequests` (`RequestID`, `PartnerID`, `Competencies`, `Deadline`, `Status`, `Timestamp`) VALUES
(2001,	201,	'Программирование, Аналитическое мышление',	'2023-12-31 00:00:00',	'В работе',	'2023-10-15 12:00:00');

DROP TABLE IF EXISTS `PreferenceCategories`;
CREATE TABLE `PreferenceCategories` (
  `CategoryID` int NOT NULL COMMENT 'Уникальный идентификатор категории намерений.',
  `CategoryName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование категории намерений.',
  PRIMARY KEY (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица категорий намерений (например, выбор курса, участие в проекте).';

INSERT INTO `PreferenceCategories` (`CategoryID`, `CategoryName`) VALUES
(601,	'Выбор курса'),
(602,	'Участие в проекте');

DROP TABLE IF EXISTS `ProcessData`;
CREATE TABLE `ProcessData` (
  `ProcessID` int NOT NULL COMMENT 'Уникальный идентификатор события.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `CourseID` int NOT NULL COMMENT 'Идентификатор курса (связан с таблицей Courses).',
  `ActionType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Тип действия (например, "Посещение", "Отправка работы").',
  `Timestamp` datetime NOT NULL COMMENT 'Время действия.',
  PRIMARY KEY (`ProcessID`),
  KEY `UserID` (`UserID`),
  KEY `CourseID` (`CourseID`),
  CONSTRAINT `ProcessData_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `ProcessData_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `Courses` (`CourseID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица данных об образовательном процессе (посещения, выполненные действия).';

INSERT INTO `ProcessData` (`ProcessID`, `UserID`, `CourseID`, `ActionType`, `Timestamp`) VALUES
(1101,	101,	801,	'Посещение занятия',	'2023-10-05 10:00:00'),
(1102,	102,	802,	'Отправка работы',	'2023-10-06 12:00:00');

DROP TABLE IF EXISTS `Projects`;
CREATE TABLE `Projects` (
  `ProjectID` int NOT NULL COMMENT 'Уникальный идентификатор проекта.',
  `Title` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование проекта.',
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Описание проекта.',
  `PartnerID` int NOT NULL COMMENT 'Идентификатор партнера (связан с таблицей Employers).',
  `StartDate` datetime NOT NULL COMMENT 'Дата начала проекта.',
  `EndDate` datetime NOT NULL COMMENT 'Дата окончания проекта.',
  `Status` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Статус проекта (например, "Активный", "Завершен").',
  PRIMARY KEY (`ProjectID`),
  KEY `PartnerID` (`PartnerID`),
  CONSTRAINT `Projects_ibfk_1` FOREIGN KEY (`PartnerID`) REFERENCES `Employers` (`EmployerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица проектов, предлагаемых партнерами или университетом.';

INSERT INTO `Projects` (`ProjectID`, `Title`, `Description`, `PartnerID`, `StartDate`, `EndDate`, `Status`) VALUES
(2101,	'Разработка CRM-системы',	'Создание системы управления клиентами',	201,	'2023-11-01 00:00:00',	'2024-02-28 00:00:00',	'Активный');

DROP TABLE IF EXISTS `StateCategories`;
CREATE TABLE `StateCategories` (
  `CategoryID` int NOT NULL COMMENT 'Уникальный идентификатор категории состояния.',
  `CategoryName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование категории состояния.',
  PRIMARY KEY (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица категорий состояний (физическое, эмоциональное, когнитивное).';

INSERT INTO `StateCategories` (`CategoryID`, `CategoryName`) VALUES
(1701,	'Физическое состояние'),
(1702,	'Эмоциональное состояние');

DROP TABLE IF EXISTS `StateData`;
CREATE TABLE `StateData` (
  `StateID` int NOT NULL COMMENT 'Уникальный идентификатор записи состояния.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `CategoryID` int NOT NULL COMMENT 'Идентификатор категории состояния (связан с таблицей StateCategories).',
  `MeasurementValue` float NOT NULL COMMENT 'Значение измеренного показателя.',
  `Timestamp` datetime NOT NULL COMMENT 'Время измерения состояния.',
  PRIMARY KEY (`StateID`),
  KEY `UserID` (`UserID`),
  KEY `CategoryID` (`CategoryID`),
  CONSTRAINT `StateData_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `StateData_ibfk_2` FOREIGN KEY (`CategoryID`) REFERENCES `StateCategories` (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица данных о состоянии пользователей (стресс, концентрация).';

INSERT INTO `StateData` (`StateID`, `UserID`, `CategoryID`, `MeasurementValue`, `Timestamp`) VALUES
(1801,	101,	1701,	80,	'2023-10-11 08:00:00'),
(1802,	102,	1702,	70,	'2023-10-12 09:00:00');

DROP TABLE IF EXISTS `TypesOfAchievements`;
CREATE TABLE `TypesOfAchievements` (
  `ID_type` int NOT NULL COMMENT 'Уникальный идентификатор типа достижения.',
  `Name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование типа достижения (например, "участие", "победитель").',
  PRIMARY KEY (`ID_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица типов достижений, таких как "участие", "победитель", "призер" и т.д.';

INSERT INTO `TypesOfAchievements` (`ID_type`, `Name`) VALUES
(1,	'участие'),
(2,	'призер 3 степени'),
(3,	'призер 2 степени'),
(4,	'победитель'),
(5,	'получение награды'),
(6,	'систематическое участие');

DROP TABLE IF EXISTS `UserAchievements`;
CREATE TABLE `UserAchievements` (
  `ID_user_achievement` int NOT NULL COMMENT 'Уникальный идентификатор записи достижения пользователя.',
  `FK_user_id` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `FK_achievement_id` int NOT NULL COMMENT 'Идентификатор достижения (связан с таблицей Achievements).',
  `Date_received` date NOT NULL COMMENT 'Дата получения достижения.',
  `Document_confirmation` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'Подтверждающий документ (например, путь к файлу или описание документа).',
  PRIMARY KEY (`ID_user_achievement`),
  KEY `FK_user_id` (`FK_user_id`),
  KEY `FK_achievement_id` (`FK_achievement_id`),
  CONSTRAINT `UserAchievements_ibfk_1` FOREIGN KEY (`FK_user_id`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `UserAchievements_ibfk_2` FOREIGN KEY (`FK_achievement_id`) REFERENCES `Achievements` (`ID_achievement`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица достижений пользователей, связывающая конкретного пользователя с его достижениями.';

INSERT INTO `UserAchievements` (`ID_user_achievement`, `FK_user_id`, `FK_achievement_id`, `Date_received`, `Document_confirmation`) VALUES
(101,	101,	1,	'2023-10-01',	'Диплом олимпиады.pdf'),
(102,	102,	2,	'2023-09-15',	'Свидетельство международной конференции.pdf'),
(103,	101,	3,	'2023-08-20',	'Фотография с места выступления.jpg'),
(104,	103,	4,	'2023-07-10',	'Приказ деканата №123.pdf');

DROP TABLE IF EXISTS `UserDataRelations`;
CREATE TABLE `UserDataRelations` (
  `RelationID` int NOT NULL COMMENT 'Уникальный идентификатор связи.',
  `UserID` int NOT NULL COMMENT 'Идентификатор пользователя (связан с таблицей Users).',
  `DiagnosticID` int DEFAULT NULL COMMENT 'Идентификатор записи диагностики (связан с таблицей DiagnosticData).',
  `ProcessID` int DEFAULT NULL COMMENT 'Идентификатор события образовательного процесса (связан с таблицей ProcessData).',
  `AssessmentID` int DEFAULT NULL COMMENT 'Идентификатор записи оценки (связан с таблицей AssessmentData).',
  `IntentionID` int DEFAULT NULL COMMENT 'Идентификатор намерения (связан с таблицей Intentions).',
  `ParticipationID` int DEFAULT NULL COMMENT 'Идентификатор записи участия (связан с таблицей ParticipationData).',
  PRIMARY KEY (`RelationID`),
  KEY `UserID` (`UserID`),
  KEY `DiagnosticID` (`DiagnosticID`),
  KEY `ProcessID` (`ProcessID`),
  KEY `AssessmentID` (`AssessmentID`),
  KEY `IntentionID` (`IntentionID`),
  KEY `ParticipationID` (`ParticipationID`),
  CONSTRAINT `UserDataRelations_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`),
  CONSTRAINT `UserDataRelations_ibfk_2` FOREIGN KEY (`DiagnosticID`) REFERENCES `DiagnosticData` (`DiagnosticID`),
  CONSTRAINT `UserDataRelations_ibfk_3` FOREIGN KEY (`ProcessID`) REFERENCES `ProcessData` (`ProcessID`),
  CONSTRAINT `UserDataRelations_ibfk_4` FOREIGN KEY (`AssessmentID`) REFERENCES `AssessmentData` (`AssessmentID`),
  CONSTRAINT `UserDataRelations_ibfk_5` FOREIGN KEY (`IntentionID`) REFERENCES `Intentions` (`IntentionID`),
  CONSTRAINT `UserDataRelations_ibfk_6` FOREIGN KEY (`ParticipationID`) REFERENCES `ParticipationData` (`ParticipationID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица связей между данными всех модулей для конкретного пользователя.';

INSERT INTO `UserDataRelations` (`RelationID`, `UserID`, `DiagnosticID`, `ProcessID`, `AssessmentID`, `IntentionID`, `ParticipationID`) VALUES
(2301,	101,	501,	1101,	1601,	701,	1901),
(2302,	102,	502,	1102,	1602,	702,	1902);

DROP TABLE IF EXISTS `UserRoles`;
CREATE TABLE `UserRoles` (
  `RoleID` int NOT NULL COMMENT 'Уникальный идентификатор роли.',
  `RoleName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Наименование роли пользователя.',
  PRIMARY KEY (`RoleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица ролей пользователей системы (студент, преподаватель, куратор, работодатель).';

INSERT INTO `UserRoles` (`RoleID`, `RoleName`) VALUES
(1,	'Студент'),
(2,	'Преподаватель'),
(3,	'Куратор'),
(4,	'Работодатель');

DROP TABLE IF EXISTS `Users`;
CREATE TABLE `Users` (
  `UserID` int NOT NULL COMMENT 'Уникальный идентификатор пользователя.',
  `FirstName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Имя пользователя.',
  `LastName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Фамилия пользователя.',
  `Email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Электронная почта пользователя (уникальна для каждого пользователя).',
  `PasswordHash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Хеш пароля пользователя.',
  `RoleID` int NOT NULL COMMENT 'Идентификатор роли пользователя (связан с таблицей UserRoles).',
  `RegistrationDate` datetime NOT NULL COMMENT 'Дата регистрации пользователя в системе.',
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `Email` (`Email`),
  KEY `RoleID` (`RoleID`),
  CONSTRAINT `Users_ibfk_1` FOREIGN KEY (`RoleID`) REFERENCES `UserRoles` (`RoleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Таблица пользователей системы, включая студентов, преподавателей, кураторов и работодателей.';

INSERT INTO `Users` (`UserID`, `FirstName`, `LastName`, `Email`, `PasswordHash`, `RoleID`, `RegistrationDate`) VALUES
(101,	'Иван',	'Иванов',	'ivan@example.com',	'hash123',	1,	'2022-09-01 00:00:00'),
(102,	'Мария',	'Сидорова',	'maria@example.com',	'hash456',	1,	'2022-09-01 00:00:00'),
(103,	'Александр',	'Петров',	'sasha@example.com',	'hash789',	2,	'2020-01-15 00:00:00'),
(104,	'Елена',	'Кузнецова',	'elena@example.com',	'hashabc',	3,	'2021-03-10 00:00:00');

-- 2025-06-25 02:13:44
