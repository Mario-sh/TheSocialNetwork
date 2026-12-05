-- ============================================================
-- migration_securite.sql — À importer UNE FOIS sur une base créée avant cette mise à jour
-- (une installation neuve avec schema.sql n'en a pas besoin)
-- ============================================================

ALTER TABLE utilisateurs
    ADD COLUMN token_expire DATETIME DEFAULT NULL AFTER token_auth,
    ADD COLUMN token_reset_expire DATETIME DEFAULT NULL AFTER token_reset;

-- Les anciens jetons étaient stockés en clair et sans expiration : on les invalide.
-- Chacun se reconnecte une fois, et les liens de réinitialisation en cours sont à redemander.
UPDATE utilisateurs SET token_auth = NULL, token_reset = NULL;
