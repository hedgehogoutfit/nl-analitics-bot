INSERT INTO video_snapshots (
    id,
    video_id,
    views_count,
    likes_count,
    comments_count,
    reports_count,
    delta_views_count,
    delta_likes_count,
    delta_comments_count,
    delta_reports_count,
    created_at,
    updated_at
)
VALUES (
    %(id)s,
    %(video_id)s,
    %(views_count)s,
    %(likes_count)s,
    %(comments_count)s,
    %(reports_count)s,
    %(delta_views_count)s,
    %(delta_likes_count)s,
    %(delta_comments_count)s,
    %(delta_reports_count)s,
    %(created_at)s,
    %(updated_at)s
)
ON CONFLICT (id) DO NOTHING;
