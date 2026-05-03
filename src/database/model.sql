CREATE DATABASE telegram_crm_bot;

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ENUMS
CREATE TYPE BOT_USERS_ROLES AS ENUM ('admin', 'customer');
CREATE TYPE ORDER_STATUS AS ENUM ('new', 'started', 'proccessing', 'done', 'canceled');

-- =========================
-- USERS
-- =========================
DROP TABLE IF EXISTS users CASCADE;
CREATE TABLE users(
    user_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_bot_id UUID NOT NULL, -- 🔥 qaysi botga tegishli
    user_chat_id BIGINT NOT NULL,
    user_username VARCHAR(64),
    user_first_name VARCHAR(64),
    user_last_name VARCHAR(64),
    user_role BOT_USERS_ROLES NOT NULL,
    user_is_deleted BOOLEAN DEFAULT FALSE,
    user_created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- BOTS
-- =========================
DROP TABLE IF EXISTS bots CASCADE;
CREATE TABLE bots (
    bot_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    bot_name VARCHAR(64) NOT NULL,
    bot_username VARCHAR(64),
    bot_token TEXT NOT NULL,
    bot_is_active BOOLEAN DEFAULT TRUE,
    bot_created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- ORDERS (qo‘shildi 🔥)
-- =========================
DROP TABLE IF EXISTS orders CASCADE;
CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_bot_id UUID NOT NULL REFERENCES bots(bot_id),
    order_customer_id UUID NOT NULL REFERENCES users(user_id),
    order_status ORDER_STATUS DEFAULT 'new',
    order_status_description TEXT DEFAULT 'description not found',
    order_last_message TEXT,
    order_created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    order_updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- MESSAGES
-- =========================
DROP TABLE IF EXISTS messages CASCADE;
CREATE TABLE messages (
    message_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    message_bot_id UUID NOT NULL REFERENCES bots(bot_id),
    message_order_id UUID NOT NULL REFERENCES orders(order_id),
    message_writer BOT_USERS_ROLES NOT NULL,
    message_writer_id UUID NOT NULL REFERENCES users(user_id),
    message_text TEXT NOT NULL,
    message_created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- INLINE MENU (soddalashtirilgan)
-- =========================
DROP TABLE IF EXISTS inlinemenu CASCADE;
CREATE TABLE inlinemenu(
    menu_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    menu_bot_id UUID NOT NULL REFERENCES bots(bot_id),
    menu_title VARCHAR(50) NOT NULL,
    menu_img TEXT,
    menu_is_active BOOLEAN DEFAULT FALSE,
    menu_created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- COUNT INLINES (fix qilingan)
-- =========================
DROP TABLE IF EXISTS count_inlines CASCADE;
CREATE TABLE count_inlines(
    count_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    count_menu_id UUID NOT NULL REFERENCES inlinemenu(menu_id),
    count_value INT DEFAULT 0,
    count_created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);