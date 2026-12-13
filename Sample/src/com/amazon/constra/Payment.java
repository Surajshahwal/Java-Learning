package com.amazon.constra;

public class Payment {
	private Long paymentId;
	private Double amount;
	private String paymentMode;
	private String status;

	public Payment(Long paymentId, Double amount, String status) {

		this.paymentId = paymentId;
		this.amount = amount;
		this.status = status;
	}

	public Payment(Long paymentId, Double amount, String paymentMode, String status) {

		this.paymentId = paymentId;
		this.amount = amount;
		this.paymentMode = paymentMode;
		this.status = status;
	}

	public static void main(String[] args) {
		Payment p = new Payment(17612347l, 4645145.00, "online", "INITIATED");
		System.out.println(p.paymentId + " " + p.amount + " " + p.paymentMode + " " + p.status);
	}

}
