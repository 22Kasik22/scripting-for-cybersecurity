def read_blocklist(path):
    result = set()

    with open(path, "r", encoding="utf-8") as file:
        for line in file:
            line = line.strip()

            if line and not line.startswith("#"):
                result.add(line)

    return result


print(read_blocklist("blocklist.txt"))  
# {'203.0.113.45', '198.51.100.7', '185.220.101.4', '192.0.2.99'}
