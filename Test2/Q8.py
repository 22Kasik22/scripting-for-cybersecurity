import csv      

def department_counts(path):
    result = {}

    with open(path, "r", encoding="utf-8") as file:
        reader = csv.DictReader(file)
        for row in reader:
            department = row["department"]

            if department in result:
                result[department] += 1
            else:
                result[department] = 1
    return result 

print (department_counts("staff.csv"))
# {'IT': 3, 'Finance': 2, 'HR': 1, 'Security': 2}
