# Day 15 GitHub Practice
#Program 1 – Calculator
#task : take two numbers and perform addition ,subtraction, multiplication ,division
#Concept: Variables, Float, Input, Operators.

num1 = float(input("Enter First Number"))
num2 = float(input("Enter Second Number"))

print("Addition:", num1 + num2)
print("Subtraction:", num1 - num2)
print("Multiplication:", num1 * num2)
print("Division:", num1 / num2)

#Program 2 – Even / Odd Number
num = int(input("Enter a number: "))

if num % 2 == 0:
    print("Even Number")
else:
    print("Odd Number")

    #Program 3 – Positive / Negative Number

    num = int(input("Enter a number: "))

if num > 0:
    print("Positive Number")
elif num < 0:
    print("Negative Number")
else:
    print("Zero")

    #Program 4 – Largest of 3 Numbers
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
c = int(input("Enter third number: "))

if a >= b and a >= c:
    print("Largest number:", a)

elif b >= a and b >= c:
    print("Largest number:", b)

else:
    print("Largest number:", c)

# Program 5 – Student Grade Calculator

marks = float(input("Enter student marks: "))

if marks >= 90:
    print("Grade A")

elif marks >= 75:
    print("Grade B")

elif marks >= 60:
    print("Grade C")

elif marks >= 40:
    print("Grade D")

else:
    print("Fail")

    # Program 8 – Fibonacci Series

n = int(input("Enter number of terms: "))

a = 0
b = 1

for i in range(n):
    print(a, end=" ")
    c = a + b
    a = b
    b = c

    # Program 9 – Count Vowels

text = input("Enter a string: ")

count = 0

for ch in text:
    if ch.lower() in "aeiou":
        count += 1

print("Total vowels:", count)

# Program 10 – Reverse a String

text = input("Enter a string: ")

reverse = text[::-1]

print("Reversed string:", reverse)

# Program 11 – Palindrome String

text = input("Enter a word: ")

reverse = text[::-1]

if text.lower() == reverse.lower():
    print("Palindrome")

else:
    print("Not a Palindrome")

    # Program 12 – Factorial of a Number

num = int(input("Enter a number: "))

factorial = 1

for i in range(1, num + 1):
    factorial = factorial * i

print("Factorial:", factorial)

# Program 13 – Prime Number Checker

num = int(input("Enter a number: "))

if num <= 1:
    print("Not a Prime Number")

else:
    for i in range(2, num):
        if num % i == 0:
            print("Not a Prime Number")
            break
    else:
        print("Prime Number")

        # Program 14 – Multiplication Table

num = int(input("Enter a number: "))

for i in range(1, 11):
    print(num, "x", i, "=", num * i)

    # Program 15 – Sum of Natural Numbers

num = int(input("Enter a number: "))

total = 0

for i in range(1, num + 1):
    total = total + i

print("Sum of natural numbers:", total)
#Task 7: Positive, Negative or Zero
num = float(input("Enter a number: "))

if num > 0:
    print("Positive Number")

elif num < 0:
    print("Negative Number")

else:
    print("Zero")

    # Task  – User Input

# Accept user's name
name = input("Enter your name: ")

# Accept user's age
age = input("Enter your age: ")

# Display user information
print("Name:", name)
print("Age:", age)

# Task  – Type Conversion

# Accept two numbers as input
num1 = input("Enter first number: ")
num2 = input("Enter second number: ")

# Convert string into integer
num1 = int(num1)
num2 = int(num2)

# Calculate addition
result = num1 + num2

# Display result
print("Addition:", result)

# Task 5 – Conditional Statements

# Accept age from the user
age = int(input("Enter your age: "))

# Check age using conditional statements
if age >= 18:
    print("You are eligible to vote")

elif age > 0:
    print("You are not eligible to vote")

else:
    print("Invalid age")
    # Practicing Pull Request in GitHub
