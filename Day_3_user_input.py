
# Student Mark Management System

# Import Modules
import math
import statistics

# User Input
student_name = input("Enter Student Name: ")

n = int(input("Enter Number of Subjects: "))

subject = []
mark = []

for i in range(n):
    sub = input(f"Enter Subject {i+1} Name: ")
    subject.append(sub)

    marks = float(input(f"Enter {sub} Marks (out of 100): "))
    mark.append(marks)


# 1. Calculate Average
def calculate_average(mark):
    return sum(mark) / len(mark)


# 2. Calculate Maximum
def calculate_max(mark):
    return max(mark)


# 3. Calculate Minimum
def calculate_min(mark):
    return min(mark)


# 4. Calculate Percentage
def calculate_percentage(mark):
    total_mark = len(mark) * 100
    obtained_mark = sum(mark)
    return (obtained_mark / total_mark) * 100


# 5. Grade Calculation
def calculate_grade(percentage):
    if percentage >= 90:
        return "A+"
    elif percentage >= 80:
        return "A"
    elif percentage >= 70:
        return "B"
    elif percentage >= 60:
        return "C"
    elif percentage >= 50:
        return "D"
    elif percentage >= 40:
        return "E"
    else:
        return "Fail"


# 6. Pass or Fail
def check_result(mark):
    if min(mark) >= 35:
        return "Pass"
    else:
        return "Fail"


# 7. Lambda Function
square = lambda x: x * x


# 8. Map Function
double_marks = list(map(lambda x: x * 2, mark))


# 9. Filter Function
passed_marks = list(filter(lambda x: x >= 35, mark))


# 10. List Comprehension
failed_marks = [x for x in mark if x < 35]


# 11. Dictionary
student_details = {
    "Name": student_name,
    "Subjects": subject,
    "Marks": mark
}


# 12. Dictionary Comprehension
subject_marks = {
    subject[i]: mark[i]
    for i in range(len(subject))
}


# 13. Modules
rounded_average = math.ceil(calculate_average(mark))
median_mark = statistics.median(mark)


# 14. Display Student Result
try:
    print("\n===== STUDENT MARK MANAGEMENT SYSTEM =====")

    print("\nStudent Name:", student_name)
    print("Subjects:", subject)
    print("Marks:", mark)

    # Normal Functions
    print("\n===== NORMAL FUNCTIONS =====")

    average = calculate_average(mark)
    print("Average Marks:", average)

    highest = calculate_max(mark)
    print("Highest Marks:", highest)

    lowest = calculate_min(mark)
    print("Lowest Marks:", lowest)

    percentage = calculate_percentage(mark)
    print("Percentage:", percentage, "%")

    grade = calculate_grade(percentage)
    print("Grade:", grade)

    result = check_result(mark)
    print("Final Result:", result)

    # Lambda Function
    print("\n===== LAMBDA FUNCTION =====")
    print("Square of 5:", square(5))

    # Map Function
    print("\n===== MAP FUNCTION =====")
    print("Double Marks:", double_marks)

    # Filter Function
    print("\n===== FILTER FUNCTION =====")
    print("Passed Marks:", passed_marks)

    # List Comprehension
    print("\n===== LIST COMPREHENSION =====")
    print("Failed Marks:", failed_marks)

    # Dictionary
    print("\n===== DICTIONARY =====")
    print("Student Details:", student_details)

    print("Subject Wise Marks:", subject_marks)

    # Modules
    print("\n===== MODULES =====")
    print("Rounded Average:", rounded_average)
    print("Median Marks:", median_mark)

except ZeroDivisionError:
    print("Cannot divide by zero")

except ValueError:
    print("Please Enter Valid Numeric Marks")

except Exception as e:
    print("Error:", e)

finally:
    print("\nResult Processing Completed")
