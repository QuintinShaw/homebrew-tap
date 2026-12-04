"""Pin the macOS bottle produced by brew for this formula version."""
import argparse
import hashlib
import json
import re
from pathlib import Path

FORMULA = "quintinshaw/tap/openasr"
RELEASES = "https://github.com/QuintinShaw/homebrew-tap/releases/download"
BEGIN = "  # BEGIN macOS bottle\n"
END = "  # END macOS bottle\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("formula", type=Path)
    parser.add_argument("metadata", type=Path)
    args = parser.parse_args()
    formula = args.formula.read_text()
    record = json.loads(args.metadata.read_text())[FORMULA]
    version = record["formula"]["pkg_version"]
    if not re.fullmatch(r"\d+\.\d+\.\d+", version) or f'  version "{version}"\n' not in formula:
        raise SystemExit("Bottle version does not match the formula")
    bottle = record["bottle"]
    root = f"{RELEASES}/openasr-v{version}"
    if bottle["root_url"] != root or bottle["rebuild"] != 0 or len(bottle["tags"]) != 1:
        raise SystemExit("Unexpected bottle release, rebuild or tag count")
    tag, data = next(iter(bottle["tags"].items()))
    cellar = bottle["cellar"]
    if tag != "arm64_sequoia" or cellar not in ("any", "any_skip_relocation"):
        raise SystemExit("Expected a relocatable macOS 15 arm64 bottle")
    name = f"openasr-{version}.{tag}.bottle.tar.gz"
    archive = args.metadata.parent / name
    digest = hashlib.sha256(archive.read_bytes()).hexdigest()
    if data["filename"] != name or data["sha256"] != digest:
        raise SystemExit("Bottle filename or SHA-256 does not match brew metadata")

    block = (BEGIN + f'  if version.to_s == "{version}"\n'
             '    bottle do\n'
             f'      root_url "{root}"\n'
             f'      sha256 cellar: :{cellar}, {tag}: "{digest}"\n'
             '    end\n  end\n' + END)
    if BEGIN in formula or END in formula:
        if formula.count(BEGIN) != 1 or formula.count(END) != 1:
            raise SystemExit("Malformed bottle block")
        start = formula.index(BEGIN)
        finish = formula.index(END, start) + len(END)
        formula = formula[:start] + block + formula[finish:]
    else:
        marker = '  on_macos do\n'
        if formula.count(marker) != 1:
            raise SystemExit("Missing macOS stanza")
        formula = formula.replace(marker, block + "\n" + marker)
    args.formula.write_text(formula)


if __name__ == "__main__":
    main()
