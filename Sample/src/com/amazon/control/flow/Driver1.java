package com.amazon.control.flow;

public class Driver1 {
	public static void main(String[] args) {
		Booking b = new Booking();
		String pnr = b.doBooking("blr", "manali", 5);
		System.out.println("Pnr is : " + pnr);
	}

}
