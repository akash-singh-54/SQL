CREATE DATABASE Codedesk_Admission_Analysys;

USE codedesk_admission_analysys;

# Course Details Table Columns

CREATE TABLE Courses (
Course_ID VARCHAR(10) PRIMARY KEY,
Course_Name VARCHAR(50),
Course_Fees DECIMAL(10,2)
);

#Student Destails TABLE Columns

CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100),
    City VARCHAR(50),
    Course_ID VARCHAR(10),
    Admission_Date DATE,

    FOREIGN KEY (Course_ID)
    REFERENCES Courses(Course_ID)
);

# Payment Details TABLE Column

CREATE TABLE Payments (
    Payment_ID INT PRIMARY KEY,
    Student_ID INT,
    Paid_Amount DECIMAL(10,2),
    Payment_Date DATE,

    FOREIGN KEY (Student_ID)
    REFERENCES Students(Student_ID)
);


