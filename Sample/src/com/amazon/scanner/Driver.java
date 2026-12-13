package com.amazon.scanner;

public class Driver {
	public static void main(String[] args) {
		String[] cities = { "Madhya Pradesh", "Maharashtra", "Rajasthan", "Uttar Pradesh", "Gujarat", "Karnataka",
				"Kerala", "Tamil Nadu", "Andhra Pradesh", "Andhra Pradesh", "Telangana", "Bihar", "Jharkhand",
				"Chhattisgarh", "West Bengal", "Odisha", "Andhra Pradesh", "Punjab", "Haryana", "Himachal Pradesh",
				"Assam", "Goa", "Madhya Pradesh", "Maharashtra", "Odisha", "Punjab" };
		for (int i = 0; i < cities.length; i++) {
			String currentState = cities[i];
			if (currentState.equals("Goa")) {
				System.out.println(currentState + ", is part of city list....");
				break;
			}
		}

	}
}
