package com.amazon.constra;

public class AccountInfo {
	double amount;
	String name;
	String phone;
	long accNo;

	public AccountInfo(double amount, String name, String phone, long accNo) {
		super();
		this.amount = amount;
		this.name = name;
		this.phone = phone;
		this.accNo = accNo;
	}

	@Override
	public String toString() {
		return "AccountInfo [amount=" + amount + ", name=" + name + ", phone=" + phone + ", accNo=" + accNo + "]";
	}

}
