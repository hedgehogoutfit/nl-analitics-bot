from db_connection import get_connection
import json
from pathlib import Path

def load_sql(path: str) -> str:
    return Path(path).read_text()

DATA_PATH = Path("videos.json")
SQL_INSERT_VIDEOS: str = load_sql("sql/insert_videos.sql")
SQL_INSERT_SNAPSHOTS: str = load_sql("sql/insert_video_snapshots.sql")

def main():
    data = json.loads(DATA_PATH.read_text())

    with get_connection() as conn:
        with conn.cursor() as cur:
            for video in data["videos"]:
                # insert / upsert video
                cur.execute(SQL_INSERT_VIDEOS, video)

                # insert snapshots one by one
                for snapshot in video["snapshots"]:
                    cur.execute(SQL_INSERT_SNAPSHOTS, snapshot)

        conn.commit()


if __name__ == "__main__":
    main()