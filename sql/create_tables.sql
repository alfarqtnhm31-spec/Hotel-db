-- SQL script to create tables for Hotel Management Access database
-- Compatible with MS Access SQL (CREATE TABLE statements)

CREATE TABLE Users (
  UserID COUNTER PRIMARY KEY,
  Username TEXT(50) NOT NULL,
  [Password] TEXT(255) NOT NULL,
  FullName TEXT(100),
  [Role] TEXT(50),
  IsActive YESNO,
  LastLogin DATETIME
);

CREATE TABLE RoomTypes (
  RoomTypeID COUNTER PRIMARY KEY,
  TypeName TEXT(50),
  Description TEXT(255),
  BaseRate CURRENCY
);

CREATE TABLE Rooms (
  RoomID COUNTER PRIMARY KEY,
  RoomNumber TEXT(20),
  RoomTypeID LONG,
  [Floor] TEXT(10),
  [Status] TEXT(30),
  Notes MEMO
);

CREATE TABLE Guests (
  GuestID COUNTER PRIMARY KEY,
  LastName TEXT(50),
  FirstName TEXT(50),
  IDNumber TEXT(50),
  Phone TEXT(30),
  Email TEXT(100),
  Address MEMO
);

CREATE TABLE Services (
  ServiceID COUNTER PRIMARY KEY,
  ServiceName TEXT(100),
  Price CURRENCY,
  Description MEMO
);

CREATE TABLE Reservations (
  ReservationID COUNTER PRIMARY KEY,
  GuestID LONG,
  RoomID LONG,
  CheckInDate DATETIME,
  CheckOutDate DATETIME,
  NumGuests INTEGER,
  [Status] TEXT(30),
  TotalAmount CURRENCY,
  Deposit CURRENCY,
  CreatedAt DATETIME,
  CreatedBy LONG
);

CREATE TABLE ReservationServices (
  ResServiceID COUNTER PRIMARY KEY,
  ReservationID LONG,
  ServiceID LONG,
  Quantity INTEGER,
  TotalPrice CURRENCY
);

CREATE TABLE Payments (
  PaymentID COUNTER PRIMARY KEY,
  ReservationID LONG,
  PaymentDate DATETIME,
  Amount CURRENCY,
  PaymentMethod TEXT(50),
  Notes MEMO
);
