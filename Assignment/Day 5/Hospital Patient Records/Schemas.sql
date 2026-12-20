CREATE DATABASE Hospital_DB;
USE Hospital_DB;

CREATE TABLE Department (
    Department_ID VARCHAR(10) PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Patient (
    Patient_ID VARCHAR(10) PRIMARY KEY,
    Patient_Name VARCHAR(50) NOT NULL,
    Address VARCHAR(100) NOT NULL
);

CREATE TABLE Doctor (
    Doctor_ID VARCHAR(10) PRIMARY KEY,
    Doctor_Name VARCHAR(50) NOT NULL,
    Department_ID VARCHAR(10),

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
);

CREATE TABLE Visit (
    Visit_ID VARCHAR(10) PRIMARY KEY,
    Patient_ID VARCHAR(10) NOT NULL,
    Doctor_ID VARCHAR(10) NOT NULL,
    Visit_Date DATE NOT NULL,
    Diagnosis VARCHAR(100),

    CHECK (Visit_Date >= '1900-01-01'),

    FOREIGN KEY (Patient_ID)
    REFERENCES Patient(Patient_ID),

    FOREIGN KEY (Doctor_ID)
    REFERENCES Doctor(Doctor_ID)
);

CREATE TABLE Visit_Prescription (
    Visit_ID VARCHAR(10),
    Prescription VARCHAR(100),

    PRIMARY KEY (Visit_ID, Prescription),

    FOREIGN KEY (Visit_ID)
    REFERENCES Visit(Visit_ID)
);

CREATE TABLE Billing (
    Bill_ID VARCHAR(10) PRIMARY KEY,
    Visit_ID VARCHAR(10) NOT NULL UNIQUE,
    Bill_Amount DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20) DEFAULT 'OPEN',

    CHECK (Bill_Amount >= 0),

    FOREIGN KEY (Visit_ID)
    REFERENCES Visit(Visit_ID)
);