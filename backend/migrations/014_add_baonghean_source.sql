INSERT INTO knowledge_sources (source_key, publisher, base_url, is_enabled)
VALUES ('BAONGHEAN', 'Báo Nghệ An', 'https://baonghean.vn/the-thao/slna/', true)
ON CONFLICT (source_key) DO UPDATE
SET publisher = EXCLUDED.publisher,
    base_url = EXCLUDED.base_url,
    is_enabled = true,
    updated_at = NOW();
