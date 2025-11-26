# Database import notes

- Uploaded DB archive path (on the assistant environment): `/mnt/data/db.zip`
- The archive was extracted into `db/` inside the project during processing.
- If a binary DB file (.sqlite, .db) was present, it was copied into `data/` and will be used by `src/server.js`.
- If an SQL dump (.sql) was present, it was executed into `data/database.sqlite` using the sqlite3 module.
- To replace the DB later, put your new file into `data/` and restart the server.

Detected DB file: `warehouse.db`
Files extracted from db.zip:
[
  "db/init_staging.sql",
  "db/source_data.sql",
  "db/warehouse.db",
  "db/.git/COMMIT_EDITMSG",
  "db/.git/config",
  "db/.git/description",
  "db/.git/HEAD",
  "db/.git/index",
  "db/.git/hooks/applypatch-msg.sample",
  "db/.git/hooks/commit-msg.sample",
  "db/.git/hooks/fsmonitor-watchman.sample",
  "db/.git/hooks/post-update.sample",
  "db/.git/hooks/pre-applypatch.sample",
  "db/.git/hooks/pre-commit.sample",
  "db/.git/hooks/pre-merge-commit.sample",
  "db/.git/hooks/pre-push.sample",
  "db/.git/hooks/pre-rebase.sample",
  "db/.git/hooks/pre-receive.sample",
  "db/.git/hooks/prepare-commit-msg.sample",
  "db/.git/hooks/push-to-checkout.sample",
  "db/.git/hooks/update.sample",
  "db/.git/info/exclude",
  "db/.git/logs/HEAD",
  "db/.git/logs/refs/heads/main",
  "db/.git/objects/1f/8b53fb3173952eb98894af3fb7e0abb5365a48",
  "db/.git/objects/23/c1b221712f59f644ff4e7c0ba988c8cc0259fe",
  "db/.git/objects/28/8f3b44eda770c8c87ce1b1e7732c78009a2c67",
  "db/.git/objects/4b/825dc642cb6eb9a060e54bf8d69288fbee4904",
  "db/.git/objects/5f/6bd923b2710b078a75d08dcdeed0b20a99bc24",
  "db/.git/objects/92/a96c4f887cda7331ebb2997d8f0a97622b4d59",
  "db/.git/refs/heads/main"
]
