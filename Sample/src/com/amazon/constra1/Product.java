package com.amazon.constra1;

public class Product {

	int productId;
	String productName;
	double price;

//con1
	public Product() {
		this(101, "Laptop", 55000.00);
		System.out.println("Default Constractor::");
	}

//con2
	public Product(int productId, String productName) {

		this(productId, productName, 0.0);
		System.out.println("Two parameterize constructor");

	}

//con3
	public Product(int productId, String productName, double price) {

		this.productId = productId;
		this.productName = productName;
		this.price = price;
		System.out.println("Three parameterize constructor");
	}

	void display() {
		System.out.println(productId);
		System.out.println(productName);
		System.out.println(price);
	}

	public static void main(String[] args) {
		Product p = new Product();
		p.display();
	}

}
