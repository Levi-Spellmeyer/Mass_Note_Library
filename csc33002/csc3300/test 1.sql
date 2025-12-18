CREATE TABLE tblEvents(
 event_id INT AUTO_INCREMENT,
 event_name VARCHAR(100),
 venue DATE,
 ticket_price DECIMAL(6,2),
 PRIMARY KEY(event_id)
);
CREATE TABLE tblCustomers(
	customer_id INT AUTO_INCREMENT,
	first_name VARCHAR(50), 
	last_name VARCHAR(50), 
	email VARCHAR(100), 
	membership_level VARCHAR(20),
    PRIMARY KEY (customer_id)
);
CREATE TABLE tblTickets(
	ticket_id INT AUTO_INCREMENT, 
	customer_id INT, 
	event_id INT,
	purchase_date DATE, 
	quantity INT, 
	total_amount DECIMAL(8, 2),
    PRIMARY KEY (ticket_id),
    FOREIGN KEY (customer_id) REFERENCES tblCustomers.customer_id
		ON DELETE CASCADE,
	FOREIGN KEY (event_id) REFERENCES tblEvents.event_id 
		ON DELETE CASCADE
);
CREATE TABLE tblSeats(
	seat_id INT AUTO_INCREMENT, 
	ticket_id INT, 
	seat_number VARCHAR(10),
	seat_row VARCHAR(5),
	section VARCHAR(10),
    PRIMARY KEY(seat_id),
    FOREIGN KEY(ticket_id) REFERENCES tblCustomers.customer_id ON DELETE CASCADE
);