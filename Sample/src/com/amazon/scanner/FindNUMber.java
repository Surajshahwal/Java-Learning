package com.amazon.scanner;

public class FindNUMber {
	public static void main(String[] args) {
		int[] number = { 10, -5, 20, -15, 30, -25, 40, -35, 50, -45, 60, -55, 70, -65, 80, -75, 90, -85, 100, -95 };
		for (int i = 0; i < number.length; i++) {
			int currentNum = number[i];
			if (currentNum < 0) {
				continue;
			} else {
				System.out.println(currentNum * 10);
			}
		}
	}

}
