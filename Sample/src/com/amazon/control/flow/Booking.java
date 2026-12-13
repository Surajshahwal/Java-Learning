package com.amazon.control.flow;

public class Booking {
	public String doBooking(String from, String to, int noOfPax) {
		String pnr = null;
		if (noOfPax > 6) { // if true only then below code executed
			// Do not allow to book
			System.err.println("As per IRCTC Policy only 6 pax allowed per PNR..");

		} else {
			pnr = "25646764";
			System.out.println("Confirm booking : " + pnr);
			System.out.println("status : Confirmed");
			System.out.println("SEAT :23 A1");

		}
		return pnr;

	}

}
