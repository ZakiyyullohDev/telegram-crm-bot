-- =========================
-- MOCK DATA INSERT
-- =========================

-- BOTS
INSERT INTO bots (bot_name, bot_username, bot_token)
VALUES 
('Burger Bot', 'burger_order_bot', 'token_123'),
('Coffee Bot', 'coffee_order_bot', 'token_456');

-- USERS (admin + customers)
INSERT INTO users (
    user_bot_id,
    user_chat_id,
    user_username,
    user_first_name,
    user_last_name,
    user_role
)
VALUES
-- ADMIN (Burger Bot)
('11111111-1111-1111-1111-111111111111', 10001, 'admin_burger', 'Ali', 'Valiyev', 'admin'),

-- CUSTOMERS (Burger Bot)
('11111111-1111-1111-1111-111111111111', 20001, 'john_doe', 'John', 'Doe', 'customer'),

-- ADMIN (Coffee Bot)
('22222222-2222-2222-2222-222222222222', 30001, 'admin_coffee', 'Hasan', 'Aliyev', 'admin'),

-- CUSTOMERS (Coffee Bot)
('22222222-2222-2222-2222-222222222222', 40001, 'coffee_lover', 'Bob', 'Smith', 'customer');

-- ORDERS
INSERT INTO orders (
    order_bot_id,
    order_customer_id,
    order_status,
    order_last_message
)
VALUES
('11111111-1111-1111-1111-111111111111', 'bbbbbbb1-bbbb-bbbb-bbbb-bbbbbbbbbbb1', 'new', '1 ta burger'),

('22222222-2222-2222-2222-222222222222', 'ccccccc1-cccc-cccc-cccc-ccccccccccc1', 'done', '1 cappuccino');

-- MESSAGES
INSERT INTO messages (
    message_bot_id,
    message_order_id,
    message_writer,
    message_writer_id,
    message_text
)
VALUES
-- Burger Bot conversation
('11111111-1111-1111-1111-111111111111', 'ddddddd1-dddd-dddd-dddd-ddddddddddd1', 'customer', 'bbbbbbb1-bbbb-bbbb-bbbb-bbbbbbbbbbb1', 'Salom, 1 ta burger bormi?'),
('11111111-1111-1111-1111-111111111111', 'ddddddd1-dddd-dddd-dddd-ddddddddddd1', 'admin', 'aaaaaaa1-aaaa-aaaa-aaaa-aaaaaaaaaaa1', 'Ha, mavjud'),
('11111111-1111-1111-1111-111111111111', 'ddddddd1-dddd-dddd-dddd-ddddddddddd1', 'customer', 'bbbbbbb1-bbbb-bbbb-bbbb-bbbbbbbbbbb1', '1 ta berin'),

-- Coffee Bot conversation
('22222222-2222-2222-2222-222222222222', 'eeeeeee1-eeee-eeee-eeee-eeeeeeeeeee1', 'customer', 'ccccccc1-cccc-cccc-cccc-ccccccccccc1', '1 cappuccino'),
('22222222-2222-2222-2222-222222222222', 'eeeeeee1-eeee-eeee-eeee-eeeeeeeeeee1', 'admin', 'aaaaaaa2-aaaa-aaaa-aaaa-aaaaaaaaaaa2', 'Tayyor!');

-- INLINE MENU
INSERT INTO inlinemenu (
    menu_bot_id,
    menu_title,
    menu_img,
    menu_is_active
)
VALUES
('11111111-1111-1111-1111-111111111111', 'Burger Menu', 'burger.png', true),
('22222222-2222-2222-2222-222222222222', 'Coffee Menu', 'coffee.png', true);

-- COUNT INLINES
INSERT INTO count_inlines (
    count_menu_id,
    count_value
)
VALUES
('hhhhhhh1-hhhh-hhhh-hhhh-hhhhhhhhhhh1', 5),
('hhhhhhh2-hhhh-hhhh-hhhh-hhhhhhhhhhh2', 3);