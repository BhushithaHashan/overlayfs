#!/bin/bash
rm -rf ./overlay_lab/{lower,upper,work,merge}
mkdir -p ./overlay_lab/{lower,upper,work,merge}
touch ./overlay_lab/lower/{os_config,appcode,readme}
echo "VERSION 1.0" | tee ./overlay_lab/lower/{os_config,appcode,readme}
rm  ./overlay_lab/upper/{python,git}
touch ./overlay_lab/upper/{python,git}
echo "python version 3.0" > ./overlay_lab/upper/python

