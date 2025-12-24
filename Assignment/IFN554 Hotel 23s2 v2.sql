DROP DATABASE IF EXISTS IFN554Hoteldb;

CREATE DATABASE IFN554Hoteldb;

USE IFN554Hoteldb;

CREATE TABLE Hotel (
	hotelNo	  CHAR(5) NOT NULL,
	hotelName CHAR(35) NOT NULL,
	city	  CHAR(35) NOT NULL,
    	CONSTRAINT hotel_PK PRIMARY KEY(hotelNo)
);

CREATE TABLE Room (
	roomNo	 CHAR(5) NOT NULL,
	hotelNo	 CHAR(5) NOT NULL,
	roomtype CHAR(35) NOT NULL,
	price	 DECIMAL(9,2) NOT NULL,
	CONSTRAINT Room_PK PRIMARY KEY(roomNo,hotelNo),
    	CONSTRAINT Hotel_Room_FK FOREIGN KEY(hotelNo) REFERENCES Hotel(hotelNo)
	);

CREATE TABLE Guest (
	guestNo	 	CHAR(5) NOT NULL,
	guestName	CHAR(55) NOT NULL,
	guestAddress 	CHAR(75) NOT NULL,
	CONSTRAINT Guest_PK PRIMARY KEY(guestNo)
);

CREATE TABLE Booking (
	hotelNo	CHAR(5) NOT NULL,
	guestNo	CHAR(5) NOT NULL,
	dateFrom date NOT NULL,
	dateTo	date,
	roomNo	CHAR(5) NOT NULL,
	CONSTRAINT Booking_PK PRIMARY KEY(hotelNo,guestNo,dateFrom),
    	CONSTRAINT Booking_Hotel_FK FOREIGN KEY(hotelNo) REFERENCES Hotel(hotelNo),
	CONSTRAINT Booking_Guest_FK FOREIGN KEY(guestNo) REFERENCES Guest(guestNo)	
);

INSERT INTO Hotel (hotelNo,hotelName,city) VALUES 
 ('H1','Ritz Hotel','Quilpie'),
 ('H2','Ramada Hotel','Charleville'),
 ('H3','Marriott Hotel','Winton'),
 ('H4','Accor Hotel','Longreach'),
 ('H5','Hyatt Hotel','Longreach'),
 ('H6','Hilton Hotel','Mount Isa'),
 ('H7','Four Seasons Hotel','Windorah');

INSERT INTO Room (roomNo,hotelNo,roomtype,price) VALUES 
 ('R1','H1','Suite',85),
 ('R2','H1','Suite',95),
 ('R3','H1','Family',95),
 ('R4','H1','Executive',115),
 ('R5','H1','Presedential',135),
 ('R1','H2','Suite',85),
 ('R2','H2','Suite',90),
 ('R3','H2','Suite',95),
 ('R4','H2','Family',105),
 ('R5','H2','Executive',135),
 ('R6','H2','Presedential',145),
 ('R1','H3','Suite',85),
 ('R2','H3','Suite',95),
 ('R3','H3','Family',115),
 ('R4','H3','Executive',135),
 ('R5','H3','Presedential',145),
 ('R1','H4','Suite',85),
 ('R2','H4','Suite',95),
 ('R3','H4','Family',115),
 ('R4','H4','Executive',135),
 ('R5','H4','Family',115),
 ('R1','H5','Suite',85),
 ('R2','H5','Suite',95),
 ('R3','H5','Family',115),
 ('R4','H5','Family',105),
 ('R5','H5','Family',105),
 ('R1','H6','Suite',85),
 ('R2','H6','Family',105),
 ('R3','H6','Family',105),
 ('R1','H7','Suite',85),
 ('R2','H7','Suite',95),
 ('R3','H7','Family',115);
 
 INSERT INTO Guest (guestNo,guestName,guestAddress) VALUES 
 ('G1','David Jonhnson','Brisbane'),
 ('G2','John Chen','Beijing'),
 ('G3','June Lee','Taiwan'),
 ('G4','Arjun Singh','Mumbai'),
 ('G5','John Smith','London');
 
INSERT INTO Booking (hotelNo,guestNo,dateFrom,dateTo,roomNo) VALUES 
 ('H1','G1','2022-07-02','2022-07-25','R1'),
 ('H2','G3','2022-07-25','2022-07-28','R6'),
 ('H3','G1','2022-08-20','2022-08-28','R3'),
 ('H4','G2','2022-08-25','2022-08-28','R4'),
 ('H5','G4','2022-09-25','2022-09-27','R1'),
 ('H1','G2','2022-10-27','2022-11-27','R5'),
 ('H2','G3','2022-11-19','2022-11-22','R4'),
 ('H2','G1','2022-11-07','2022-11-18','R1'),
 ('H4','G2','2022-12-25','2023-01-28','R1'),
 ('H5','G4','2022-12-15','2023-01-17','R3'),
 ('H1','G1','2023-01-02','2023-01-25','R4'),
 ('H1','G2','2023-01-12','2023-01-25','R2'),
 ('H6','G1','2023-01-02','2023-01-25','R1'),
 ('H7','G3','2023-02-20','2023-03-26','R2'),
 ('H7','G1','2023-02-02','2023-03-24','R1'),
 ('H7','G1','2023-03-02','2023-03-15','R3'),
 ('H4','G1','2023-04-02','2023-05-15','R3'),
 ('H1','G1','2023-05-29','2023-06-12','R1');
