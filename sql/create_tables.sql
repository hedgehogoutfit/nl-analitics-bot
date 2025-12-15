create table videos(
    id uuid primary key,
    creator_id varchar(32) not null,

    video_created_at timestamptz not null,

    views_count integer not null,
    likes_count integer not null,
    comments_count integer not null,
    reports_count integer not null,

    created_at TIMESTAMPTZ NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL
);

create table video_snapshots(
    id varchar(32) primary key,
    video_id uuid not null
            references videos(id)
            on delete cascade,
    views_count integer not null,
    likes_count INTEGER NOT NULL,
    comments_count INTEGER NOT NULL,
    reports_count INTEGER NOT NULL,

    delta_views_count INTEGER NOT NULL,
    delta_likes_count INTEGER NOT NULL,
    delta_comments_count INTEGER NOT NULL,
    delta_reports_count INTEGER NOT NULL,

    created_at TIMESTAMPTZ NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL
);

