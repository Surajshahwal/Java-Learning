package com.amazon.control.flow;

public class MakeMyTrip {
	public void tripDisc(String src, String dest, int fare) {
		double desc = 0.0;

		if (fare <= 5000) {
			System.out.println("no Discount Applied....");
		} else if (fare <= 10000) {
			desc = fare * 0.10;
			System.out.println("10% of total fare as descount :: " + desc);
		} else {
			desc = fare * 0.15;
			System.out.println("15% descount :: " + desc);
		}
//maximum desc limit
		if (desc > 1250) {
			desc = 1250;
			System.out.println("discount per coustomer is only :: " + desc);
		}
		System.out.println("Source:: " + src);
		System.out.println("Destination :: " + dest);
		System.out.println("total fare :: " + fare);
		System.out.println("Final far :: " + (fare - desc));

	}

}
