package com.amazon.constra;

public class Product {
	String productName;
	double price;
	String description;
	String quantity;

	public Product(String name, double price, String desc, String quantity) {

		this.productName = name;
		this.price = price;
		this.description = desc;
		this.quantity = quantity;

	}

	public Product(String name, String desc) {
		this.productName = name;
		this.description = desc;
	}

	public Product() {

	}

}
