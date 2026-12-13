package com.amazon.constra1.supe;

public class Product {
	int productId;
	String productName;
	double price;

	public Product(int productId, String productName, double price) {

		this.productId = productId;
		this.productName = productName;
		this.price = price;
		System.out.println("Product calsss Contructor");
	}

}
