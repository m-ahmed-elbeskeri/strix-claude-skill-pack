#!/usr/bin/env python3
"""Launch the local VAmPI benchmark target with a chosen vulnerability mode."""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser(description="Run the local VAmPI benchmark app.")
    parser.add_argument("--port", type=int, default=5000, help="Port to bind")
    parser.add_argument(
        "--vulnerable",
        type=int,
        choices=(0, 1),
        default=1,
        help="Run the benchmark in vulnerable (1) or hardened (0) mode",
    )
    parser.add_argument(
        "--token-ttl",
        type=int,
        default=300,
        help="JWT lifetime in seconds",
    )
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parents[2]
    vampi_root = repo_root / ".benchmarks" / "VAmPI"

    os.environ["vulnerable"] = str(args.vulnerable)
    os.environ["tokentimetolive"] = str(args.token_ttl)
    os.chdir(vampi_root)
    sys.path.insert(0, str(vampi_root))

    import app as vampi_app  # noqa: PLC0415

    vampi_app.vuln_app.run(host="0.0.0.0", port=args.port, debug=False)


if __name__ == "__main__":
    main()
