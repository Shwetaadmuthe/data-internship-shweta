# student mark management
import math
import statistics

student_name = "shweta"
subject = ["Python", "Java", "Sql", "Html", "Css"]
mark = [80,90,45,55,60]

# average
def calculate_average(mark): 
    average = sum(mark) / len(mark)
    return average

#calculate min max
def calculate_max(mark):
    return max(mark)
def calculate_min(mark):
    return min (mark)

# percentage
def calculate_percentage(mark, total_mark):
    obtained_mark = sum(mark) 
    percentage = obtained_mark / len(mark)*100
    return percentage

# grade calculation
def calculate_grade(percentage):
    if percentage >= 90:
        return("A+")
    elif percentage >= 80: 
        return("A")

    elif percentage >= 70:
        return("B")

    elif percentage >= 60:
        return("C")
    elif percentage >= 50: 
        return("D")
    elif percentage >= 40: 
        return("E")
    else:
        return(fail) 
    #pass or fail 
def check_result(mark):
    if min(mark) >= 35:
        return "Pass"
    else:
        return "Fail"

# lambda function,map,filter
 #  Lambda Function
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
# math and statistics modules
rounded_average = math.ceil(calculate_average(mark))
median_mark = statistics.median(mark)
       



# function call or display student result with excepation handling
try:
    print("Student Name:", student_name)
    print("Subject:", subject)
    print("Mark:", mark)

    result = calculate_average(mark)
    print("Average:", result)

    highest = calculate_max(mark)
    print("Highest_mark:", highest)
    lowest = calculate_min(mark)
    print("lowset_mark:", lowest)

    total_percentage = calculate_percentage(mark, 500)
    print("Total Percentage:", total_percentage)
    percentage = 85
    grade = calculate_grade(percentage) 
    print("Grade:",grade)
    print (check_result(mark))


# Lambda Function function call or execute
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

    print("\nSubject Wise Marks:", subject_marks)

    # Modules
    print("\n===== MODULES =====")
    print("Rounded Average:", rounded_average)
    print("Median Marks:", median_mark)

except ZeroDivisionError:
    print("cannot divede by zero")
except ValueError:
    print("Invalid value")
finally:
    print("Result Processing Completed")  