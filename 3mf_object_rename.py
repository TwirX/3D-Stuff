#!/usr/bin/env python3
import argparse
import html
import os
import re
import tempfile
import zipfile


def rename_3mf(path: str, new_name: str) -> None:
    escaped_name = html.escape(new_name, quote=True).encode("utf-8")
    target_dir = os.path.dirname(path) or "."
    fd, tmp = tempfile.mkstemp(suffix=".3mf", dir=target_dir)
    os.close(fd)

    try:
        with zipfile.ZipFile(path) as zin, zipfile.ZipFile(
            tmp, "w", zipfile.ZIP_DEFLATED
        ) as zout:
            for item in zin.infolist():
                data = zin.read(item.filename)
                if item.filename.endswith(".model"):
                    data = re.sub(
                        rb'(<object\b[^>]*\bname=")[^"]*(")',
                        rb"\g<1>" + escaped_name + rb"\2",
                        data,
                    )
                zout.writestr(item, data)
        os.replace(tmp, path)
    except BaseException:
        if os.path.exists(tmp):
            os.remove(tmp)
        raise


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Set the object name inside a .3mf file."
    )
    parser.add_argument("path", help="Path to the .3mf file")
    parser.add_argument("name", help="New object name")
    args = parser.parse_args()

    rename_3mf(args.path, args.name)


if __name__ == "__main__":
    main()

