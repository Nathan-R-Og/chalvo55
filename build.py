import subprocess
import argparse
from glob import glob

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Configure the project")
    #parser.add_argument(
    #    "infile",
    #    type=str
    #)
    args = parser.parse_args()

    #build images
    #could be ninja/makefile. kinda dgaf rn
    images = glob("gfx/*.png")
    for image in images:
        output = image.replace(".png", ".2bpp")
        subprocess.run(['rgbgfx',
                        "-o", output,
                        "-c", "dmg=1E",
                        image])

    subprocess.run(f"rgbasm -o game.o src/game.asm", shell = True, executable="/bin/bash")
    subprocess.run(f"rgblink -n game.sym -m game.map -o game.gb game.o", shell = True, executable="/bin/bash")
    subprocess.run(f"rgbfix -v -p 255 game.gb", shell = True, executable="/bin/bash")