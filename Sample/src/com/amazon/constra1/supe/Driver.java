package com.amazon.constra1.supe;

public class Driver {
	public static void main(String[] args) {
		System.out.println("Main method started");
		ElectronicProduct p = new ElectronicProduct(101, "Iphone", 2500000.00, 2);
		p.Dispaly();
		System.out.println("Main method ended");
	}

}
