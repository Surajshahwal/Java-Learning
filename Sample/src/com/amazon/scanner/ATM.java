package com.amazon.scanner;

import java.util.Scanner;

public class ATM {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		int choice;
		do {
			System.out.println("1. check balance");
			System.out.println("2. withdrow money");
			System.out.println("3. Exit");
			choice = sc.nextInt();
		} while (choice != 3);
		System.out.println("Thnak you for using atm.");
		sc.close();
	}
}
