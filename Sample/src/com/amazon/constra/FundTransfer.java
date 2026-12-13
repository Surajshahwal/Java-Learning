package com.amazon.constra;

public class FundTransfer {
	private Long senderAccount;
	private Long receiverAccount;
	private Double amount;
	private String transactionStatus;

	public FundTransfer(Long senderAccount, Long receiverAccount, Double amount) {
		super();
		this.senderAccount = senderAccount;
		this.receiverAccount = receiverAccount;
		this.amount = amount;
		this.transactionStatus = "INITIATED";
	}

	public static void main(String[] args) {
		FundTransfer fund = new FundTransfer(24854l, 2164256l, 15554.00);
		System.out.println(
				fund.senderAccount + " " + fund.receiverAccount + " " + fund.amount + " " + fund.transactionStatus);
	}
}
