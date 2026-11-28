"""
@author jcoreaa@unah.hn 20231003748
@author acxel.canales@unah.hn 20241000716
@author janior.barahona@unah.hn 20221003748
@version v1.0.0
@date 24/11/26

"""
import sys

keys = sys.argv[1].split(",")

read_data = lambda: str(sys.stdin.read()).strip().split("\n")
process_item = lambda text: str(text).strip().split(",")
process_data = lambda array, keys: [
    {
        f"{keys[key]}": f"{process_item(item)[key]}"
        for key in range(len(keys))
    }
    for item in array
    if str(item).strip() != ""
]

print(process_data(read_data(), keys))
