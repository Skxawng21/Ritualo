-- ============================================================
-- РАЗГРАНИЧЕНИЕ ПРАВ ДОСТУПА (MySQL / OpenServer)
-- ============================================================
-- ВАЖНО:
-- 1) Выполнять под root (или другим администратором MySQL).
-- 2) Замените пароли на свои надёжные пароли перед выполнением.
-- 3) Скрипт создаёт ОТДЕЛЬНЫХ MySQL-пользователей для ролей приложения.
--    Это разграничение прав на уровне СУБД (дополнительно к ролям в таблице roles).
-- 4) Если пользователи уже существуют — можно сначала выполнить DROP USER.
-- ============================================================

USE `PP`;

-- (Опционально) удалить старых пользователей, если пересоздаёте
-- DROP USER IF EXISTS 'pp_admin'@'localhost';
-- DROP USER IF EXISTS 'pp_client'@'localhost';

-- ------------------------------------------------------------
-- 1. Администратор БД для приложения (полный доступ к БД PP)
-- ------------------------------------------------------------
CREATE USER IF NOT EXISTS 'pp_admin'@'localhost' IDENTIFIED BY 'Admin_Strong_Password_123!';

-- Полные права на БД проекта (включая создание/изменение таблиц, процедур и т.д.)
GRANT ALL PRIVILEGES ON `PP`.* TO 'pp_admin'@'localhost';

-- ------------------------------------------------------------
-- 2. Клиентский пользователь БД (ограниченные права)
-- ------------------------------------------------------------
-- Этот пользователь подходит для серверной части, которая обслуживает обычного клиента.
-- Он НЕ может удалять таблицы/БД, менять структуру, удалять товары/заказы.
-- Он может:
--   - читать каталог (товары, цвета, размеры, категории)
--   - создавать/читать/обновлять свои корзины и позиции корзины (контроль "своих" данных делается в backend по user_id)
--   - создавать заказы и позиции заказа
--   - создавать кастомные детали могилы
--   - читать свои заказы (фильтрация по user_id — в backend)
--   - регистрироваться / обновлять свой профиль (через backend)

CREATE USER IF NOT EXISTS 'pp_client'@'localhost' IDENTIFIED BY 'Client_Strong_Password_123!';

-- Сначала убираем все права (на случай пересоздания политики)
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'pp_client'@'localhost';

-- Чтение справочников и каталога
GRANT SELECT ON `PP`.`roles`            TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`categories`       TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`colors`           TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`size_variants`    TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`products`         TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`product_colors`   TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`product_variants` TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`product_images`   TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`v_catalog_products` TO 'pp_client'@'localhost';

-- Пользователи/адреса (backend должен ограничивать доступ только своим user_id)
-- role_id имеет DEFAULT 2 (клиент), is_active DEFAULT 1 — при регистрации их можно не указывать.
-- Менять role_id / is_active / чужой профиль клиенту НЕльзя: это делает только администратор.
GRANT SELECT (id, role_id, full_name, email, phone, password_hash, is_active, created_at, updated_at)
  ON `PP`.`users` TO 'pp_client'@'localhost';
GRANT INSERT (full_name, email, phone, password_hash)
  ON `PP`.`users` TO 'pp_client'@'localhost';
GRANT UPDATE (full_name, phone, password_hash)
  ON `PP`.`users` TO 'pp_client'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON `PP`.`user_addresses` TO 'pp_client'@'localhost';

-- Корзина
GRANT SELECT, INSERT, UPDATE, DELETE ON `PP`.`carts`      TO 'pp_client'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON `PP`.`cart_items` TO 'pp_client'@'localhost';

-- Заказы (клиент может создавать и смотреть; изменение/удаление заказов — только админ)
GRANT SELECT, INSERT ON `PP`.`orders`      TO 'pp_client'@'localhost';
GRANT SELECT, INSERT ON `PP`.`order_items` TO 'pp_client'@'localhost';

-- Кастомные детали могилы: клиент создаёт заявку и уточняет её параметры.
-- status, extra_price, manager_notes, order_id и order_item_id меняет только администратор.
-- Backend при создании должен принудительно ставить status='draft', extra_price=0.
GRANT SELECT ON `PP`.`custom_grave_orders` TO 'pp_client'@'localhost';
GRANT INSERT ON `PP`.`custom_grave_orders` TO 'pp_client'@'localhost';
GRANT UPDATE (
  deceased_full_name, birth_date, death_date, epitaph_text, material,
  color_id, size_variant_id, width_cm, height_cm, thickness_cm,
  portrait_url, engraving_details, installation_needed,
  installation_address, desired_install_date
) ON `PP`.`custom_grave_orders` TO 'pp_client'@'localhost';

-- Просмотр представлений по заказам (фильтровать по user_id на backend)
GRANT SELECT ON `PP`.`v_order_details`             TO 'pp_client'@'localhost';
GRANT SELECT ON `PP`.`v_custom_grave_order_details` TO 'pp_client'@'localhost';

-- Историю статусов клиенту обычно не нужно менять (можно дать только SELECT при необходимости)
GRANT SELECT ON `PP`.`order_status_history` TO 'pp_client'@'localhost';

FLUSH PRIVILEGES;

-- ------------------------------------------------------------
-- 3. Проверка выданных прав
-- ------------------------------------------------------------
SHOW GRANTS FOR 'pp_admin'@'localhost';
SHOW GRANTS FOR 'pp_client'@'localhost';

-- ============================================================
-- РЕКОМЕНДАЦИЯ ПО ИСПОЛЬЗОВАНИЮ В ПРИЛОЖЕНИИ
-- ============================================================
-- Вариант А (проще для учебного проекта):
--   - backend подключается к БД под pp_admin (или root в локальной разработке)
--   - разграничение прав администратора/клиента реализуется в коде по roles.code
--
-- Вариант Б (правильнее):
--   - отдельный backend-аккаунт для админских операций использует pp_admin
--   - клиентские операции используют pp_client
--   - дополнительно в SQL-запросах всегда фильтровать данные по текущему user_id
--
-- ВАЖНО: Права MySQL не заменяют проверку авторизации в приложении.
-- Например, GRANT SELECT на orders позволяет читать таблицу orders,
-- поэтому backend обязан добавлять WHERE user_id = ? для клиента.
