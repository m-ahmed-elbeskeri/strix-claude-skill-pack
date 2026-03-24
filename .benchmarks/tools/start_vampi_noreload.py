import argparse
import os
import sys


def main() -> None:
    parser = argparse.ArgumentParser(description="Start a VAmPI instance without Flask reloader.")
    parser.add_argument("--instance-dir", required=True, help="Path to the VAmPI instance directory")
    parser.add_argument("--port", required=True, type=int, help="Port to bind")
    args = parser.parse_args()

    instance_dir = os.path.abspath(args.instance_dir)
    os.chdir(instance_dir)
    if instance_dir not in sys.path:
        sys.path.insert(0, instance_dir)

    from config import vuln_app  # pylint: disable=import-error

    vuln_app.run(host="0.0.0.0", port=args.port, debug=False, use_reloader=False)


if __name__ == "__main__":
    main()
