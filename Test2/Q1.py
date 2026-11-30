def double_all(numbers):
    result = []

    for number in numbers:
        result.append(number * 2)

    return result

print (double_all([1, 2, 3]))     # [2, 4, 6]
print (double_all([-5, 0, 10]))   # [-10, 0, 20]
print (double_all([]))            # []