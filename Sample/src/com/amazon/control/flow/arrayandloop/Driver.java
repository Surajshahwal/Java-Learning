package com.amazon.control.flow.arrayandloop;

public class Driver {

	public static void main(String[] args) {

		/*
		 * SbiBank[] bank = new SbiBank[5]; bank[0] = new SbiBank("raj", 2500.00,
		 * "9301412394"); bank[1] = new SbiBank("ankush", 200.00, "8224926283"); bank[2]
		 * = new SbiBank("john", 500.00, "5456412245"); bank[3] = new SbiBank("zeesa",
		 * 5000.00, "4452123422"); bank[4] = new SbiBank("aj hoge", 1500.00,
		 * "85256546212"); for (int i = 0; i <= bank.length; i++) { if
		 * (bank[i].accountBanalce < 2000) { System.out.println(bank[i].customerName);
		 * 
		 * } }
		 */
		int[] arr = new int[4];
		arr[0] = 2344;
		arr[1] = 21564;
		arr[2] = 454;
		arr[3] = 42845;
		for (int i = 0; i < arr.length; i++) {
			System.out.println(arr[i]);
		}

	}
}
