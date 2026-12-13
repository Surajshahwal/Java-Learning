package com.ecom.service;

import java.time.LocalDateTime;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ecom.dao.OrderDao;
import com.ecom.entity.Order;
import com.ecom.request.OrderRequest;
import com.ecom.response.OrderResponse;

@Service
public class OrderService {
	@Autowired
	private OrderDao orderDao;

// Place Order
	public Integer placeOrder(OrderRequest orderRequest) {

		Order order = new Order();
		order.setCustomerName(orderRequest.getCustomerName());
		order.setMobileNumber(orderRequest.getMobileNumber());
		order.setProductName(orderRequest.getProductName());
		order.setQuantity(orderRequest.getQuantity());
		order.setDeliveryAddress(orderRequest.getDeliveryAddress());
		order.setOrderDate(LocalDateTime.now());
		order.setOrderStatus("PLACED");
		Order saveOrders = orderDao.save(order);

		return saveOrders.getOrderId();

	}

	public OrderResponse getOrderById(Integer orderId) {

		Optional<Order> byId = orderDao.findById(orderId);
		if (byId.isPresent()) {
			Order order = byId.get();
			
			
			OrderResponse response = new OrderResponse();
			response.setOrderId(order.getOrderId());
			response.setCustomerName(order.getCustomerName());
			response.setMobileNumber(order.getMobileNumber());
			response.setProductName(order.getProductName());
			response.setQuantity(order.getQuantity());
			response.setDeliveryAddress(order.getDeliveryAddress());
			response.setOrderDate(order.getOrderDate());
			response.setOrderStatus(order.getOrderStatus());
			return response;
			
			
		}
		return null;

	}


}
