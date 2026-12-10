"""Manage a stopped, dedicated PostgreSQL cluster for the latency runner."""

from contextlib import contextmanager
import os
from pathlib import Path
import subprocess


TABLE = "dcql_rq4_jsonschema.template_library"
WARM_RUNS = 10
DISCARD = 2


class Experiment:
    def __init__(self, args):
        self.folder = Path(__file__).resolve().parents[2]
        self.data = args.pgdata.resolve(strict=True)
        self.ctl = args.pg_bin.resolve(strict=True) / "pg_ctl"
        self.client = args.psql or args.pg_bin.resolve(strict=True) / "psql"
        self.log = args.output.resolve() / "postgresql.log"
        self.socket = args.socket.resolve(strict=True)
        self.port = str(args.port)
        self.user = args.user
        self.database = args.database
        if (not (self.data / "PG_VERSION").is_file() or self.database != "dcql_rq4_bench"
                or not self.socket.is_dir()):
            raise ValueError("Use a dedicated PostgreSQL data directory, socket directory and dcql_rq4_bench database.")
        self.env = os.environ | {"PGCLIENTENCODING": "UTF8", "LC_ALL": "C"}

    def control(self, *args, check=True):
        return subprocess.run([self.ctl, "-D", self.data, *args], env=self.env,
                              capture_output=True, text=True, timeout=40, check=check)

    @contextmanager
    def started(self):
        if self.control("status", check=False).returncode == 0 or (self.data / "postmaster.pid").exists():
            raise RuntimeError("The dedicated cluster must be stopped before a cold-cache run.")
        self.log.parent.mkdir(parents=True, exist_ok=True)
        self.control("start", "-w", "-t", "30", "-l", self.log)
        try:
            yield
        finally:
            self.control("stop", "-w", "-t", "30", "-m", "fast")

    def execute(self, script):
        command = [self.client, "-X", "-Atq", "-v", "ON_ERROR_STOP=1", "-h", self.socket,
                   "-p", self.port, "-U", self.user, "-d", self.database, "-f", "-"]
        return subprocess.run(command, input=script, text=True, encoding="utf-8",
                              env=self.env, capture_output=True, timeout=40)

    def psql(self, script):
        result = self.execute(script)
        result.check_returncode()
        return result.stdout
