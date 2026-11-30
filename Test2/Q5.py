def count_words(text):
    result = {}
    words = text.lower().split()

    for word in words:
        if word in result:
            result[word] += 1
        else:
            result[word] = 1

    return result

print (count_words("The cat and the hat"))
# {'the': 2, 'cat': 1, 'and': 1, 'hat': 1}

print (count_words(""))
# {}