package com.amazon.constra;

public class Driver2 {
	public static void main(String[] args) {
		Notification notification = new Notification();
		notification.sendNotification("sms");
		notification.sendNotification("email");
		notification.sendNotification("other");

	}

}
