package com.eatm.dao;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.eatm.entity.Employee;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Query;

@Component
public class Employeedao {

	@Autowired
	EntityManager entityManager;

	@Autowired
	EntityTransaction entityTransaction;

	public Employee saveEmployee(Employee employee) {
		entityTransaction.begin();
		entityManager.persist(employee);
		entityTransaction.commit();
		return employee;
	}

	public Employee updateEmployee(Employee employee) {
		entityTransaction.begin();
		entityManager.flush();
		entityTransaction.commit();
		return employee;
	}

	public Employee deleteEmployee(Employee employee) {
		entityTransaction.begin();
		entityManager.remove(employee);
		entityTransaction.commit();
		return employee;
	}

	public Employee findbyEmployeeId(int id) {
		return entityManager.find(Employee.class, id);
	}

	public List<Employee> findByAllEmployee() {
		Query query = entityManager.createQuery("SELECT e FROM Employee e");
		List<Employee> list = query.getResultList();
		if (list != null) {
			return list;
		} else
			return null;
	}
	
	public Employee findByEmailAndPassword(String email , String password)
	{
		List<Employee> list = entityManager
	            .createQuery(
	                "SELECT e FROM Employee e WHERE e.email = :email AND e.password = :password",
	                Employee.class
	            )
	            .setParameter("email", email)
	            .setParameter("password", password)
	            .getResultList();

	    return list.isEmpty() ? null : list.get(0);
	}
	

}
