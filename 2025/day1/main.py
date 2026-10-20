password = 0
currentValue = 50

with open("day1\\input.txt", "r") as file:
    for line in file:
        char = line.strip()[0]
        num = int(line.strip()[1:])

        if char == "R":
            currentValue += num
        elif char == "L":
            currentValue -= num
        currentValue %= 100

        if currentValue == 0:
            password += 1

print(password)