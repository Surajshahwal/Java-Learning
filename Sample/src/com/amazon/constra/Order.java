package com.amazon.constra;

public class Order {
	private Integer orderId;
	private Integer customerId;
	private Double totalAmount;
	private String status;

	public Order(Integer orderId, Integer customerId, Double totalAmount, String status) {
		super();
		this.orderId = orderId;
		this.customerId = customerId;
		this.totalAmount = totalAmount;
		this.status = status;
	}

	public static void main(String[] args) {
		Order order = new Order(101, 2566, 259648.00, "Pending");
		System.out.println(order.orderId + " " + order.customerId + " " + order.status);
	}

}
