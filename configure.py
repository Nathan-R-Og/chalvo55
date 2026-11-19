import argparse
import subprocess
import shutil
import os
import tools.yamlSplit
from glob import glob

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Configure the project")
    parser.add_argument(
        "-i", "--infile",
        nargs='?',
        type=str,
    )
    args = parser.parse_args()

    tools.yamlSplit.doSplit("split")

    if os.path.exists("gfx/"):
        shutil.rmtree("gfx/")
    os.mkdir("gfx/")

    images = glob("split/img/*.bin")
    for image in images:
        base = os.path.basename(image)
        if base == "image_list.bin":
            continue
        base = base.replace(".bin", ".png")
        subprocess.run(["rgbgfx",
                        "-r", "32",
                        "-o", image,
                        "-c", "dmg=1E",
                        f"gfx/{base}"])
        print(f"generating {base}...")

    if args.infile:
        #formatGame
        if os.path.exists("disassembly/"):
            shutil.rmtree("disassembly/")

        subprocess.run(["python3", "mgbdis/mgbdis.py", args.infile])
        open("disassembly/game.asm", "w", encoding="UTF-8").writelines(
            open("src/game.asm", "r", encoding="UTF-8").readlines()
        )
        print("game.asm copied!")
        print("deleting useless asms...")
        deletes = list(range(0x6, 0x20))
        for delete in deletes:
            string = '{:03X}'.format(delete).lower()
            os.remove("disassembly/bank_"+string+".asm")

        print("done! your repo is now spick and span! :D")
