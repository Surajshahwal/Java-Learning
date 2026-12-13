	package com.rapido.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.rapido.entity.BookingEntity;
import com.rapido.repo.BookingRepository;
import com.rapido.request.BookingRequest;
import com.rapido.responce.BookingResponse;

@Service
public class BookingService {
	@Autowired
	BookingRepository bookingRepo;

	public BookingResponse doRidebooking(BookingRequest request) {
		BookingEntity bookingEntity = new BookingEntity();
		bookingEntity.setCustomerName(request.getCustomerName());
		bookingEntity.setDropLocation(request.getDropLocation());
		bookingEntity.setEstimatedFare(request.getEstimatedFare());
		bookingEntity.setPickupLocation(request.getPickupLocation());
		bookingEntity.setVehicleType(request.getVehicleType());
		BookingEntity bookingEntityResponse = bookingRepo.save(bookingEntity);
		if (bookingEntityResponse.getId() > 0) {
			System.out.println("Booking done.... and booking id is ::" + bookingEntityResponse.getId());

		}
		BookingResponse response = new BookingResponse();
		response.setBookingId(bookingEntityResponse.getId());
		response.setBookingStatus("Confirm");
		response.setCustomerName(bookingEntityResponse.getCustomerName());
		return response;

	}

}
