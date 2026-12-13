package com.amazon.constra;

public class Driver1 {
	public static void main(String[] args) {
		Product p = new Product();
		Product p1 = new Product("Laptop", "it is a new version laptop ");
		Product p2 = new Product("Tshirt", 2500.00, "red color shirt", "2");
		System.out.println(p2.description + " " + p2.price + " " + p2.productName + " " + p2.quantity);
		System.out.println(p1.description +" ,"  + p1.productName );
	}

}
