def invert_dict(d):
    result = {}

    for key, value in d.items():
        result[value] = key

    return result

print (invert_dict({'a': 1, 'b': 2}))                    # {1: 'a', 2: 'b'}
print (invert_dict({'admin': 'S001', 'guest': 'S002'}))  # {'S001': 'admin', 'S002': 'guest'}
print (invert_dict({}))                                  # {}