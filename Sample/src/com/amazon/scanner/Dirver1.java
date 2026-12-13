package com.amazon.scanner;

import java.util.Scanner;

public class Dirver1 {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		System.out.println("Enter price:");
		int price = 0;
		if (sc.hasNextInt()) {
			price = sc.nextInt();
		} else {
			System.out.println("Please enter price in right formate ");
		}
		System.out.println("price:: " + price);
		sc.close();
	}
}
