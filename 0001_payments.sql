-- FazeUp: таблицы для Telegram Stars.
-- Существующую таблицу users и балансы НЕ удалять и НЕ пересоздавать.

CREATE TABLE IF NOT EXISTS invoices (
  payload TEXT PRIMARY KEY,
  telegram_id TEXT NOT NULL,
  amount INTEGER NOT NULL CHECK (amount >= 10),
  status TEXT NOT NULL DEFAULT 'pending',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS payments (
  telegram_payment_charge_id TEXT PRIMARY KEY,
  invoice_payload TEXT NOT NULL UNIQUE,
  telegram_id TEXT NOT NULL,
  amount INTEGER NOT NULL CHECK (amount >= 10),
  currency TEXT NOT NULL CHECK (currency = 'XTR'),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_invoices_telegram_id
  ON invoices (telegram_id);

CREATE INDEX IF NOT EXISTS idx_payments_telegram_id
  ON payments (telegram_id);

-- Баланс начисляется только при фактической вставке уникальной записи payment.
-- Повторный Telegram update не создаст вторую запись и не начислит баланс повторно.
CREATE TRIGGER IF NOT EXISTS credit_payment
AFTER INSERT ON payments
BEGIN
  UPDATE users
  SET balance = balance + NEW.amount
  WHERE telegram_id = NEW.telegram_id;
END;
