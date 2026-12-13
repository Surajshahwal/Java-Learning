package com.amazon.constra1.supe;

public class ElectronicProduct extends Product {

	int warrenty;

	public ElectronicProduct(int productId, String productName, double price, int warnty) {
		super(productId, productName, price);
		this.warrenty = warnty;
		System.out.println("Electratic product :: Contractur");

	}

	void Dispaly() {
		System.out.println(productId);
		System.out.println(productName);
		System.out.println(price);
		System.out.println(warrenty + "Years");
	}

}
