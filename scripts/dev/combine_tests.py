import os
import glob
from pathlib import Path

def combine_test_files():
    project_root = str(Path(__file__).resolve().parent.parent.parent)
    tests_dir = os.path.join(project_root, "tests")
    output_file = os.path.join(project_root, "test_netvisor.txt")

    # Find all test_*.py files recursively
    pattern = os.path.join(tests_dir, "**", "test_*.py")
    test_files = glob.glob(pattern, recursive=True)

    # Sort the files alphabetically by path
    test_files.sort()

    print(f"Found {len(test_files)} test files to combine.")

    try:
        with open(output_file, "w", encoding="utf-8") as out:
            for filepath in test_files:
                rel_path = os.path.relpath(filepath, project_root)
                out.write(f"# ==========================================\n")
                out.write(f"# File: {rel_path}\n")
                out.write(f"# ==========================================\n\n")
                try:
                    with open(filepath, "r", encoding="utf-8") as f:
                        content = f.read()
                        out.write(content)
                except Exception as e:
                    out.write(f"# Error reading file: {e}\n")
                out.write("\n\n")
        print(f"Successfully combined and wrote all files to: {output_file}")
    except Exception as e:
        print(f"Failed to write output file: {e}")

if __name__ == "__main__":
    combine_test_files()
