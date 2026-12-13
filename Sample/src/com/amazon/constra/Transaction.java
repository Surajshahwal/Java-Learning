package com.amazon.constra;

public class Transaction {
	long transactionId;
	double amount;
	String transactionType;
	String status;

	// First constructor
	Transaction(long id, double amount) {
		this.transactionId = id;
		this.amount = amount;
		this.status = "INITIATED";
	}

	// Second constructor
	Transaction(long id, double amount, String type) {

		this(id, amount); // Constructor chaining

		this.transactionType = type;
	}

	public static void main(String[] args) {

		Transaction t = new Transaction(101, 5000, "DEPOSIT");

		System.out.println(t.transactionId);
		System.out.println(t.amount);
		System.out.println(t.transactionType);
		System.out.println(t.status);
	}
}

