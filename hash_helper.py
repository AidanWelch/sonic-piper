import sys
import hashlib

inp = " ".join(sys.argv[1:])

print(hashlib.sha1(inp.encode('utf-8')).hexdigest())
