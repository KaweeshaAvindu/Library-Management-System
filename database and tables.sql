CREATE DATABASE LibrarySystem;

CREATE TABLE Members (
    memberId INT IDENTITY PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL,
    gender CHAR(10) NOT NULL,
    nationalId VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    membertype VARCHAR(10) NOT NULL
);

CREATE TABLE Books (
    bookId INT IDENTITY PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    author VARCHAR(255) NOT NULL,
    classification VARCHAR(10) NOT NULL,
    isReference BIT NOT NULL,
    status VARCHAR(10) NOT NULL
);

CREATE TABLE Loans (
    loanId INT IDENTITY PRIMARY KEY,
    memberId INT NOT NULL,
    bookId INT NOT NULL,
    loanDate DATE NOT NULL,
    returnDate DATE,
    loanStatus VARCHAR(10) NOT NULL,
    FOREIGN KEY (memberId) REFERENCES Members(memberId),
    FOREIGN KEY (bookId) REFERENCES Books(bookId)
);

CREATE TABLE Reservations (
    reservationId INT IDENTITY PRIMARY KEY,
    memberId INT NOT NULL,
    bookId INT NOT NULL,
    reservationDate DATE NOT NULL,
    FOREIGN KEY (memberId) REFERENCES Members(memberId),
    FOREIGN KEY (bookId) REFERENCES Books(bookId)
);

