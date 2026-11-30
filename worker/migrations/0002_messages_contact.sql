-- Migration 0002 : messages reçus par le formulaire de contact (conservés 365 jours, puis supprimés chaque jour).
CREATE TABLE IF NOT EXISTS messages_contact (
  id      TEXT PRIMARY KEY,
  email   TEXT NOT NULL CHECK (length(email) BETWEEN 3 AND 254),
  sujet   TEXT NOT NULL CHECK (length(sujet) BETWEEN 1 AND 150),
  message TEXT NOT NULL CHECK (length(message) BETWEEN 1 AND 3000),
  cree_le TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);
CREATE INDEX IF NOT EXISTS idx_messages_contact_cree_le ON messages_contact (cree_le);
