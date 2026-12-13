package com.ecom.controller;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ecom.request.OrderRequest;
import com.ecom.response.OrderResponse;
import com.ecom.service.OrderService;

@Controller

public class OrderController {

	private static final Logger logger = LogManager.getLogger(OrderController.class);

	@Autowired
	private OrderService orderService;

	// Place Order Page
	@GetMapping("/placeOrder")
	public String showPlaceOrder() {
		logger.info(" Place Order Page");
		return "placeOrder";

	}

	// save Customer Order
	@PostMapping("/placeOrder")
	public String placeOrder(@ModelAttribute OrderRequest orderRequest, Model model) {
		logger.info("Place Order Request Received");
		try {
			Integer orderId = orderService.placeOrder(orderRequest);
			logger.info("Order palaced Successfully. Order ID : {} ", orderId);
			model.addAttribute("orderId", orderId);
			return "orderSuccess";

		} catch (Exception e) {
			logger.error("Error eccured while placing order ", e);
			model.addAttribute("message", "Unable to place order. Please try again.");
			return "placeOrder";
		}
	}

	// Track OrderPage
	@GetMapping("/trackOrder")
	public String showTrackOrder() {
		logger.info("Opening Track Order page");
		return "trackOrder";
	}

	// search order By Id
	@PostMapping("/trackOrder")
	public String trackOrder(@RequestParam("orderId") Integer orderId, Model model) {

		logger.info("Tracking order with ID: {}", orderId);

		try {
			OrderResponse response = orderService.getOrderById(orderId);

			if (response != null) {

				logger.info("Order found successfully. Order ID: {}", orderId);

				model.addAttribute("order", response);
				model.addAttribute("message", "Order found successfully!");
			} else {

				logger.warn("Order not found. Order ID: {}", orderId);

				model.addAttribute("message", "Order ID not found.");
			}

		} catch (Exception e) {
			logger.error("Error occurred while tracking order ID: {}", orderId, e);
			model.addAttribute("message", "Unable to track order. Please try again.");

		}
		return "trackOrder";

	}

}
