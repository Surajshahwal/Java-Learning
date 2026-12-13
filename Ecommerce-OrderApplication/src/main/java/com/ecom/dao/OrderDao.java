package com.ecom.dao;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.ecom.entity.Order;

@Repository
public interface OrderDao extends CrudRepository<Order, Integer> {

}
