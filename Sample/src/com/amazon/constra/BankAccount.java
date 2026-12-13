package com.amazon.constra;

public class BankAccount {
	private Long accountNumber;
	private String accountHolder;
	private Double balance;
	private String accountType;
	static String bankName = "SBI";

	public BankAccount(Long accountNumber, String accountHolder, Double balance, String accountType) {
		super();
		this.accountNumber = accountNumber;
		this.accountHolder = accountHolder;
		this.balance = balance;
		this.accountType = accountType;
	}

	public static void main(String[] args) {
		BankAccount.bankName = "Union";
		BankAccount acc = new BankAccount(7233020010010653l, "Suraj", 7987.00, "Saving");
		System.out.println(acc.accountHolder + "," + acc.accountNumber + " ," + acc.balance + ", " + acc.accountType
				+ "," + bankName);
	}
}
