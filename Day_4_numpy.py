import numpy as np

print("NumPy Version:", np.__version__)
print("NumPy Installed Successfully!")

# Day 4 - NumPy

import numpy as np

print("NumPy Library Installed Successfully!")

# Create a 1D Array
sales = np.array([1200, 1500, 1800, 2000,
                  2200, 2500, 2800, 3000])

print("Sales Data:", sales)

# Array Dimension

print("Array Dimension:", sales.ndim)
# Array Shape

print("Array Shape:", sales.shape)
print("Total Elements:", sales.size)
# Array Indexing

print("First Day Sales:", sales[0])
print("Third Day Sales:", sales[2])
print("Last Day Sales:", sales[-1])

# Array Slicing

print("First Three Days:", sales[:3])
print("Last Three Days:", sales[-3:])
print("Day 2 to Day 5:", sales[1:5])

# 2D Array

sales_matrix = np.array([
    [1200, 1500, 1800, 2000],
    [2200, 2500, 2800, 3000]
])

print("Sales Matrix:")
print(sales_matrix)
print("Dimension:", sales_matrix.ndim)
print("Shape:", sales_matrix.shape)
print("Total Elements:", sales_matrix.size)

print("First Row:", sales_matrix[0])
print("Second Row:", sales_matrix[1])

print("First Row First Value:", sales_matrix[0, 0])
print("Second Row Third Value:", sales_matrix[1, 2])
# Reshape 1D Array into 2D Array

new_sales = sales.reshape(4, 2)

print("Reshaped Sales:")
print(new_sales)

print("New Shape:", new_sales.shape)

# Arithmetic Operations

a = np.array([10, 20, 30])
b = np.array([5, 10, 15])

print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
print("Division:", a / b)

# Sales Arithmetic Operations

print("Original Sales:", sales)

print("Sales Increased by 500:", sales + 500)

print("Sales Reduced by 200:", sales - 200)

print("Double Sales:", sales * 2)

print("Half Sales:", sales / 2)

print("Total Sales:", np.sum(sales))

print("Average Sales:", np.mean(sales))

print("Maximum Sales:", np.max(sales))

print("Minimum Sales:", np.min(sales))

print("Median:", np.median(sales))

print("Standard Deviation:", np.std(sales))

print("25th Percentile:", np.percentile(sales, 25))

print("75th Percentile:", np.percentile(sales, 75))

# Statistical Analysis

print("\nSTATISTICAL ANALYSIS")

print("Total Sales:", np.sum(sales))
print("Average Sales:", np.mean(sales))
print("Maximum Sales:", np.max(sales))
print("Minimum Sales:", np.min(sales))
print("Median:", np.median(sales))
print("Standard Deviation:", np.std(sales))
print("25th Percentile:", np.percentile(sales, 25))
print("75th Percentile:", np.percentile(sales, 75))

# Matrix Multiplication

matrix_a = np.array([
    [1, 2],
    [3, 4]
])

matrix_b = np.array([
    [5, 6],
    [7, 8]
])

result = np.dot(matrix_a, matrix_b)

print("\nMatrix A:")
print(matrix_a)

print("\nMatrix B:")
print(matrix_b)

print("\nMatrix Multiplication:")
print(result)

# Reshaping Practice

numbers = np.array([10, 20, 30, 40, 50, 60])

reshaped = numbers.reshape(3, 2)

print("\nOriginal Array:")
print(numbers)

print("\nReshaped Array:")
print(reshaped)

print("\nNew Shape:", reshaped.shape)