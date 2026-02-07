package com.eatm.dao;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.eatm.entity.Address;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

@Component
public class Addresdao {

	// CRUD methods

	@Autowired
	EntityManager entityManager;

	@Autowired
	EntityTransaction entityTransaction;

	public Address saveAddress(Address address) {
		entityTransaction.begin();
		entityManager.persist(address);
		entityTransaction.commit();
		return address;
	}

	public Address updateAddres(Address address) {
		entityTransaction.begin();
		entityManager.merge(address);
		entityTransaction.commit();
		return address;
	}

	public Address deleteAddress(Address address) {
		entityTransaction.begin();
		entityManager.remove(address);
		entityTransaction.commit();
		return address;
	}

	public Address findbyAddresId(int id) {
		return entityManager.find(Address.class, id);
	}

	public List<Address> findByAllAddress() {
		Query query = entityManager.createQuery("SELECT a FROM Address a");
		List<Address> list = new ArrayList<Address>();
		if (list != null) {
			return list;
		} else
			return null;
	}

}
