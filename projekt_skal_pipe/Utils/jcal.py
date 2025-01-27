"""
HOW TO RUN FOR 7MARS:
1. cd into folder where jcal.py is
2. do python3 ./jcal.py num1 num2 (does not matter what order or if lowercase)
3. ex from address 5c to 40, python3 ./jcal.py 5c 40, or python3 ./jcal.py 40 5c
4. result :
    Jumping backwards: 
    DECIMAL: -28, HEX: 0x1c, BIN: 11111100100
    Jumping Forwards: 
    DECIMAL: 28, HEX: 0x1c, BIN: 00000011100

5. choose if you want to jump back i.e from 5c to 40, or if you want to jump from 40 to 5c 
6. dont forget to copy with ctrl+shift+c :)
"""

import sys

end = '\033[0m'
red = '\033[31m'
red_bg = '\033[41m'
green_bg = '\033[42m'

def twos(num, num_bits):
   return bin(num & ((1 << num_bits) - 1))[2:].zfill(num_bits)


if len(sys.argv) > 3:
    print(red + "Too many arguments, try again with only 2..." + end)
    exit(-1)
try:
    arg1 = int(sys.argv[1], 16)
    arg2 = int(sys.argv[2], 16)
except:
    print(red + "Numbers only..." + end)
    exit(-1)

if int(sys.argv[2], 16) > int(sys.argv[1], 16):
    sys.argv[1], sys.argv[2] = sys.argv[2], sys.argv[1]

if ((arg1 - arg2) % 4 != 0 ):
    print(red + "DECIMAL: {}, is not divisble by 4".format((arg1 - arg2)) + end)
    exit(-1)

print(red_bg + "Jumping backwards: " + end)
print(red_bg +"DECIMAL: {}, HEX: {}, BIN: {}".format((arg2 - arg1), hex(arg1 - arg2), twos(arg2 - arg1, 11)) + end)

print(green_bg + "Jumping Forwards: " + end)
print(green_bg +"DECIMAL: {}, HEX: {}, BIN: {}".format((arg1 - arg2), hex(arg1 - arg2), twos(arg1 - arg2, 11)) + end)