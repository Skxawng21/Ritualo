-- ============================================================
-- База данных для сайта (OpenServer / MySQL 8+ / MariaDB 10.4+)
-- Проект: PP
-- Кодировка: utf8mb4
-- ============================================================

-- 1) Создание базы данных
DROP DATABASE IF EXISTS `PP`;
CREATE DATABASE `PP`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `PP`;

-- ============================================================
-- 2) Справочники и пользователи
-- ============================================================

-- Роли в системе (бизнес-роли)
CREATE TABLE `roles` (
  `id`          TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code`        VARCHAR(32)      NOT NULL COMMENT 'Системный код: admin, client',
  `name`        VARCHAR(64)      NOT NULL COMMENT 'Название роли',
  `description` VARCHAR(255)     NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_roles_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `roles` (`code`, `name`, `description`) VALUES
  ('admin',  'Администратор', 'Полный доступ к управлению сайтом и данными'),
  ('client', 'Клиент',        'Покупатель: просмотр каталога, корзина, оформление заказов');

-- Пользователи сайта
CREATE TABLE `users` (
  `id`            INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  `role_id`       TINYINT UNSIGNED NOT NULL DEFAULT 2 COMMENT 'По умолчанию - клиент',
  `full_name`     VARCHAR(150)     NOT NULL,
  `email`         VARCHAR(150)     NOT NULL,
  `phone`         VARCHAR(30)      NULL,
  `password_hash` VARCHAR(255)     NOT NULL COMMENT 'Хэш пароля (bcrypt/argon2), НЕ хранить пароль в открытом виде',
  `is_active`     TINYINT(1)       NOT NULL DEFAULT 1,
  `created_at`    DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`    DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`),
  KEY `idx_users_role_id` (`role_id`),
  CONSTRAINT `fk_users_role`
    FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Адреса доставки/контакты клиента (опционально, но удобно)
CREATE TABLE `user_addresses` (
  `id`          INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `user_id`     INT UNSIGNED  NOT NULL,
  `label`       VARCHAR(100)  NULL COMMENT 'Например: Дом, Офис',
  `city`        VARCHAR(100)  NULL,
  `street`      VARCHAR(150)  NULL,
  `house`       VARCHAR(30)   NULL,
  `postcode`    VARCHAR(20)   NULL,
  `comment`     VARCHAR(255)  NULL,
  `is_default`  TINYINT(1)    NOT NULL DEFAULT 0,
  `created_at`  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_addresses_user_id` (`user_id`),
  CONSTRAINT `fk_user_addresses_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 3) Каталог товаров
-- ============================================================

-- Категории товаров
CREATE TABLE `categories` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(120) NOT NULL,
  `slug`        VARCHAR(120) NOT NULL,
  `description` TEXT         NULL,
  `is_active`   TINYINT(1)   NOT NULL DEFAULT 1,
  `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categories_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Справочник цветов (можно добавлять новые)
CREATE TABLE `colors` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`       VARCHAR(80)  NOT NULL COMMENT 'Название цвета: Черный, Красный и т.д.',
  `hex_code`   VARCHAR(7)   NULL COMMENT 'HEX-код, например #2F2F2F',
  `is_active`  TINYINT(1)   NOT NULL DEFAULT 1,
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_colors_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Справочник размеров/комплектаций (можно расширять)
CREATE TABLE `size_variants` (
  `id`          INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  `code`        VARCHAR(50)    NOT NULL COMMENT 'Системный код',
  `name`        VARCHAR(100)   NOT NULL COMMENT 'Отображаемое название',
  `description` VARCHAR(255)   NULL,
  `sort_order`  INT            NOT NULL DEFAULT 0,
  `is_active`   TINYINT(1)     NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_size_variants_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Товары (базовая карточка)
CREATE TABLE `products` (
  `id`           INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  `category_id`  INT UNSIGNED   NULL,
  `name`         VARCHAR(200)   NOT NULL,
  `slug`         VARCHAR(220)   NOT NULL,
  `description`  TEXT           NULL,
  `base_price`   DECIMAL(10,2)  NOT NULL DEFAULT 0.00 COMMENT 'Базовая цена (может переопределяться в product_variants)',
  `main_image`   VARCHAR(500)   NULL COMMENT 'Путь/URL к главному изображению',
  `is_custom`    TINYINT(1)     NOT NULL DEFAULT 0 COMMENT '1 = товар/услуга с кастомной конфигурацией (например, могила на заказ)',
  `is_active`    TINYINT(1)     NOT NULL DEFAULT 1,
  `created_at`   DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_products_slug` (`slug`),
  KEY `idx_products_category_id` (`category_id`),
  KEY `idx_products_is_active` (`is_active`),
  CONSTRAINT `fk_products_category`
    FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Доступные цвета товара (многие-ко-многим)
CREATE TABLE `product_colors` (
  `product_id` INT UNSIGNED NOT NULL,
  `color_id`   INT UNSIGNED NOT NULL,
  PRIMARY KEY (`product_id`, `color_id`),
  KEY `idx_product_colors_color_id` (`color_id`),
  CONSTRAINT `fk_product_colors_product`
    FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT `fk_product_colors_color`
    FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Варианты товара по размеру/комплектации (конкретная цена и остаток)
CREATE TABLE `product_variants` (
  `id`              INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  `product_id`      INT UNSIGNED   NOT NULL,
  `size_variant_id` INT UNSIGNED   NOT NULL,
  `sku`             VARCHAR(80)    NULL COMMENT 'Артикул',
  `price`           DECIMAL(10,2)  NOT NULL COMMENT 'Цена для этого размера/комплектации',
  `old_price`       DECIMAL(10,2)  NULL COMMENT 'Старая цена (для скидки)',
  `stock_qty`       INT            NOT NULL DEFAULT 0 COMMENT 'Остаток (0 = под заказ)',
  `weight_kg`       DECIMAL(8,2)   NULL,
  `is_active`       TINYINT(1)     NOT NULL DEFAULT 1,
  `created_at`      DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`      DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_product_variants_product_size` (`product_id`, `size_variant_id`),
  UNIQUE KEY `uq_product_variants_sku` (`sku`),
  KEY `idx_product_variants_product_id` (`product_id`),
  KEY `idx_product_variants_size_variant_id` (`size_variant_id`),
  CONSTRAINT `fk_product_variants_product`
    FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT `fk_product_variants_size`
    FOREIGN KEY (`size_variant_id`) REFERENCES `size_variants` (`id`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Галерея изображений товара (доп. фото)
CREATE TABLE `product_images` (
  `id`         INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `product_id` INT UNSIGNED  NOT NULL,
  `image_url`  VARCHAR(500)  NOT NULL,
  `alt_text`   VARCHAR(200)  NULL,
  `sort_order` INT           NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_product_images_product_id` (`product_id`),
  CONSTRAINT `fk_product_images_product`
    FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
-- ============================================================
-- 4) Корзина
-- ============================================================

-- Корзина пользователя (одна активная на пользователя)
CREATE TABLE `carts` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    INT UNSIGNED NOT NULL,
  `status`     ENUM('active', 'converted', 'abandoned') NOT NULL DEFAULT 'active',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_carts_user_active` (`user_id`, `status`),
  KEY `idx_carts_user_id` (`user_id`),
  CONSTRAINT `fk_carts_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Позиции в корзине
CREATE TABLE `cart_items` (
  `id`                 INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  `cart_id`            INT UNSIGNED   NOT NULL,
  `product_id`         INT UNSIGNED   NOT NULL,
  `product_variant_id` INT UNSIGNED   NULL COMMENT 'Выбранный размер/комплектация',
  `color_id`           INT UNSIGNED   NULL COMMENT 'Выбранный цвет',
  `quantity`           INT UNSIGNED   NOT NULL DEFAULT 1,
  `unit_price`         DECIMAL(10,2)  NOT NULL DEFAULT 0.00 COMMENT 'Цена на момент добавления (для отображения)',
  `created_at`         DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`         DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_cart_items_cart_id` (`cart_id`),
  KEY `idx_cart_items_product_id` (`product_id`),
  KEY `idx_cart_items_variant_id` (`product_variant_id`),
  KEY `idx_cart_items_color_id` (`color_id`),
  CONSTRAINT `fk_cart_items_cart`
    FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT `fk_cart_items_product`
    FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT `fk_cart_items_variant`
    FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL,
  CONSTRAINT `fk_cart_items_color`
    FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 5) Заказы
-- ============================================================

CREATE TABLE `orders` (
  `id`              INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  `user_id`         INT UNSIGNED   NOT NULL,
  `cart_id`         INT UNSIGNED   NULL COMMENT 'Корзина, из которой был создан заказ',
  `status`          ENUM('new', 'pending_payment', 'paid', 'in_progress', 'shipped', 'completed', 'cancelled')
                    NOT NULL DEFAULT 'new',
  `payment_status`  ENUM('unpaid', 'paid', 'refunded', 'partial')
                    NOT NULL DEFAULT 'unpaid',
  `payment_method`  ENUM('cash', 'card', 'online', 'bank_transfer') NULL,
  `delivery_method` ENUM('pickup', 'courier', 'transport_company') NULL,
  `subtotal_amount` DECIMAL(10,2)  NOT NULL DEFAULT 0.00 COMMENT 'Сумма по товарам',
  `delivery_amount` DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
  `discount_amount` DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
  `total_amount`    DECIMAL(10,2)  NOT NULL DEFAULT 0.00 COMMENT 'Итог к оплате',
  `customer_name`   VARCHAR(150)   NOT NULL COMMENT 'Снимок данных клиента на момент заказа',
  `customer_phone`  VARCHAR(30)    NULL,
  `customer_email`  VARCHAR(150)   NULL,
  `delivery_address` VARCHAR(500)  NULL,
  `comment`         TEXT           NULL,
  `created_at`      DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`      DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_orders_user_id` (`user_id`),
  KEY `idx_orders_status` (`status`),
  KEY `idx_orders_created_at` (`created_at`),
  CONSTRAINT `fk_orders_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT `fk_orders_cart`
    FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Позиции заказа (снимок цены/варианта на момент покупки)
CREATE TABLE `order_items` (
  `id`                 INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  `order_id`           INT UNSIGNED   NOT NULL,
  `product_id`         INT UNSIGNED   NULL,
  `product_variant_id` INT UNSIGNED   NULL,
  `color_id`           INT UNSIGNED   NULL,
  `product_name`       VARCHAR(200)   NOT NULL COMMENT 'Снимок названия товара',
  `variant_name`       VARCHAR(100)   NULL COMMENT 'Снимок названия размера/комплектации',
  `color_name`         VARCHAR(80)    NULL COMMENT 'Снимок названия цвета',
  `sku`                VARCHAR(80)    NULL,
  `quantity`           INT UNSIGNED   NOT NULL DEFAULT 1,
  `unit_price`         DECIMAL(10,2)  NOT NULL,
  `line_total`         DECIMAL(10,2)  NOT NULL COMMENT 'quantity * unit_price',
  PRIMARY KEY (`id`),
  KEY `idx_order_items_order_id` (`order_id`),
  KEY `idx_order_items_product_id` (`product_id`),
  CONSTRAINT `fk_order_items_order`
    FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT `fk_order_items_product`
    FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL,
  CONSTRAINT `fk_order_items_variant`
    FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL,
  CONSTRAINT `fk_order_items_color`
    FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
-- ============================================================
-- 6) Детали кастомного заказа "могила"
-- ============================================================
-- Один заказ может содержать несколько кастомных позиций.
-- Привязка к order_items позволяет хранить и цену/кол-во в общей
-- структуре заказа, а здесь — детальную конфигурацию.

CREATE TABLE `custom_grave_orders` (
  `id`                   INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  `order_id`             INT UNSIGNED   NOT NULL,
  `order_item_id`        INT UNSIGNED   NULL COMMENT 'Связь с конкретной позицией заказа',
  `deceased_full_name`   VARCHAR(200)   NULL COMMENT 'ФИО усопшего для гравировки',
  `birth_date`           DATE           NULL,
  `death_date`           DATE           NULL,
  `epitaph_text`         TEXT           NULL COMMENT 'Текст эпитафии',
  `material`             VARCHAR(100)   NULL COMMENT 'Материал: гранит, мрамор и т.д.',
  `color_id`             INT UNSIGNED   NULL COMMENT 'Цвет изделия',
  `size_variant_id`      INT UNSIGNED   NULL COMMENT 'Размер/комплектация',
  `width_cm`             DECIMAL(8,2)   NULL,
  `height_cm`            DECIMAL(8,2)   NULL,
  `thickness_cm`         DECIMAL(8,2)   NULL,
  `portrait_url`         VARCHAR(500)   NULL COMMENT 'Фото/портрет для гравировки',
  `engraving_details`    TEXT           NULL COMMENT 'Доп. пожелания по гравировке/оформлению',
  `installation_needed`  TINYINT(1)     NOT NULL DEFAULT 0,
  `installation_address` VARCHAR(500)   NULL,
  `desired_install_date` DATE           NULL,
  `extra_price`          DECIMAL(10,2)  NOT NULL DEFAULT 0.00 COMMENT 'Наценка за кастомизацию',
  `manager_notes`        TEXT           NULL COMMENT 'Внутренние заметки менеджера/админа',
  `status`               ENUM('draft','confirmed','in_production','ready','installed','cancelled')
                         NOT NULL DEFAULT 'draft',
  `created_at`           DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`           DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_custom_grave_orders_order_id` (`order_id`),
  KEY `idx_custom_grave_orders_order_item_id` (`order_item_id`),
  KEY `idx_custom_grave_orders_status` (`status`),
  CONSTRAINT `fk_custom_grave_orders_order`
    FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT `fk_custom_grave_orders_item`
    FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL,
  CONSTRAINT `fk_custom_grave_orders_color`
    FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL,
  CONSTRAINT `fk_custom_grave_orders_size`
    FOREIGN KEY (`size_variant_id`) REFERENCES `size_variants` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 7) История статусов заказа (полезно для админки)
-- ============================================================
CREATE TABLE `order_status_history` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id`    INT UNSIGNED NOT NULL,
  `old_status`  VARCHAR(50)  NULL,
  `new_status`  VARCHAR(50)  NOT NULL,
  `changed_by`  INT UNSIGNED NULL COMMENT 'ID пользователя (админ/менеджер), кто изменил статус',
  `comment`     VARCHAR(255) NULL,
  `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_order_status_history_order_id` (`order_id`),
  CONSTRAINT `fk_order_status_history_order`
    FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT `fk_order_status_history_user`
    FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
-- ============================================================
-- 8) Начальные данные (справочники)
-- ============================================================

-- Цвета (можно добавлять новые через INSERT в таблицу colors)
INSERT INTO `colors` (`name`, `hex_code`, `is_active`) VALUES
  ('Черный',        '#1C1C1C', 1),
  ('Серый',         '#7A7A7A', 1),
  ('Белый',         '#F2F2F2', 1),
  ('Красный',       '#B22222', 1),
  ('Коричневый',    '#6B4F3A', 1),
  ('Зеленый',       '#2E6B4F', 1);

-- Размеры/комплектации (включая "самую большую комплектацию")
INSERT INTO `size_variants` (`code`, `name`, `description`, `sort_order`, `is_active`) VALUES
  ('standard',  'Обычная',                  'Базовый размер/комплектация',                   10, 1),
  ('extended',  'Увеличенная',              'Увеличенный размер/расширенная комплектация',  20, 1),
  ('premium',   'Премиальная',              'Премиальные материалы/улучшенная комплектация', 30, 1),
  ('exclusive', 'Эксклюзивная (максимальная)', 'Самая большая комплектация с максимальным набором опций', 40, 1);

-- Пример категории и товара (можно удалить/изменить)
INSERT INTO `categories` (`name`, `slug`, `description`) VALUES
  ('Памятники', 'pamyatniki', 'Памятники и надгробные изделия');

INSERT INTO `products` (`category_id`, `name`, `slug`, `description`, `base_price`, `main_image`, `is_custom`, `is_active`)
VALUES
  (1, 'Памятник классический', 'pamyatnik-klassicheskiy', 'Базовая модель памятника с возможностью выбора цвета и комплектации.', 15000.00, NULL, 0, 1),
  (1, 'Памятник на заказ (кастомная могила)', 'pamyatnik-na-zakaz', 'Индивидуальный заказ с гравировкой, размерами и установкой.', 20000.00, NULL, 1, 1);

-- Привязка цветов к первому товару
INSERT INTO `product_colors` (`product_id`, `color_id`)
SELECT 1, c.id FROM `colors` c WHERE c.name IN ('Черный', 'Серый', 'Коричневый');

-- Варианты (размер/комплектация) для первого товара
INSERT INTO `product_variants` (`product_id`, `size_variant_id`, `sku`, `price`, `old_price`, `stock_qty`, `is_active`)
SELECT 1, sv.id,
       CONCAT('PM-CL-', UPPER(sv.code)),
       CASE sv.code
         WHEN 'standard'  THEN 15000.00
         WHEN 'extended'  THEN 19000.00
         WHEN 'premium'   THEN 25000.00
         WHEN 'exclusive' THEN 32000.00
         ELSE 15000.00
       END,
       NULL,
       CASE sv.code WHEN 'standard' THEN 10 ELSE 5 END,
       1
FROM `size_variants` sv;

-- Тестовый администратор (пароль нужно заменить на реальный хэш!)
-- ВАЖНО: пароль_hash ниже - ЗАГЛУШКА. Сгенерируйте bcrypt/argon2 хэш в приложении.
INSERT INTO `users` (`role_id`, `full_name`, `email`, `phone`, `password_hash`, `is_active`)
SELECT r.id, 'Администратор сайта', 'admin@example.com', '+70000000000',
       '$2y$10$REPLACE_WITH_REAL_BCRYPT_HASH__________________________', 1
FROM `roles` r WHERE r.code = 'admin';

-- Тестовый клиент
INSERT INTO `users` (`role_id`, `full_name`, `email`, `phone`, `password_hash`, `is_active`)
SELECT r.id, 'Тестовый клиент', 'client@example.com', '+71111111111',
       '$2y$10$REPLACE_WITH_REAL_BCRYPT_HASH__________________________', 1
FROM `roles` r WHERE r.code = 'client';

-- ============================================================
-- 9) Полезные представления (views)
-- ============================================================

-- Каталог с ценами по вариантам
CREATE OR REPLACE VIEW `v_catalog_products` AS
SELECT
  p.id            AS product_id,
  p.name          AS product_name,
  p.slug          AS product_slug,
  p.description,
  p.main_image,
  p.is_custom,
  c.name          AS category_name,
  sv.id           AS size_variant_id,
  sv.code         AS size_code,
  sv.name         AS size_name,
  pv.id           AS variant_id,
  pv.sku,
  pv.price,
  pv.stock_qty,
  pv.is_active    AS variant_is_active
FROM products p
LEFT JOIN categories c      ON c.id = p.category_id
LEFT JOIN product_variants pv ON pv.product_id = p.id
LEFT JOIN size_variants sv  ON sv.id = pv.size_variant_id
WHERE p.is_active = 1;

-- Детали заказов (шапка + позиции)
CREATE OR REPLACE VIEW `v_order_details` AS
SELECT
  o.id              AS order_id,
  o.created_at      AS order_date,
  o.status          AS order_status,
  o.payment_status,
  o.total_amount,
  o.customer_name,
  o.customer_phone,
  o.customer_email,
  o.delivery_address,
  oi.id             AS order_item_id,
  oi.product_name,
  oi.variant_name,
  oi.color_name,
  oi.quantity,
  oi.unit_price,
  oi.line_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.id;

-- Кастомные детали могилы в заказе
CREATE OR REPLACE VIEW `v_custom_grave_order_details` AS
SELECT
  o.id                AS order_id,
  o.status            AS order_status,
  o.customer_name,
  o.customer_phone,
  cg.id               AS custom_grave_id,
  cg.deceased_full_name,
  cg.birth_date,
  cg.death_date,
  cg.material,
  col.name            AS color_name,
  sv.name             AS size_name,
  cg.width_cm,
  cg.height_cm,
  cg.thickness_cm,
  cg.epitaph_text,
  cg.engraving_details,
  cg.installation_needed,
  cg.installation_address,
  cg.desired_install_date,
  cg.extra_price,
  cg.status           AS custom_status,
  cg.manager_notes
FROM custom_grave_orders cg
JOIN orders o ON o.id = cg.order_id
LEFT JOIN colors col ON col.id = cg.color_id
LEFT JOIN size_variants sv ON sv.id = cg.size_variant_id;
