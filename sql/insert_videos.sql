INSERT INTO videos (
    id,
    creator_id,
    video_created_at,
    views_count,
    likes_count,
    comments_count,
    reports_count,
    created_at,
    updated_at
)
VALUES (
    %(id)s,
    %(creator_id)s,
    %(video_created_at)s,
    %(views_count)s,
    %(likes_count)s,
    %(comments_count)s,
    %(reports_count)s,
    %(created_at)s,
    %(updated_at)s
)
ON CONFLICT (id) DO UPDATE SET
    views_count = EXCLUDED.views_count,
    likes_count = EXCLUDED.likes_count,
    comments_count = EXCLUDED.comments_count,
    reports_count = EXCLUDED.reports_count,
    updated_at = EXCLUDED.updated_at;
