package com.amazon.constra;

public class Notification {

	public void sendNotification(String type) {
		System.out.println("NotificationService.sendNofication()");
		if (type.equalsIgnoreCase("sms")) {
			sendSMS();
		} else if (type.contentEquals("email")) {
			sendEmail();
		} else {
			sendWhataApp();
		}
	}

	private void sendSMS() {
		System.out.println("NotificationService.sendSMS()");
	}

	private void sendEmail() {
		System.out.println("NotificationService.sendEmail()");
	}

	private void sendWhataApp() {
		System.out.println("NotificationService.sendWhatsApp()");
	}
}
