package com.eatm.dao;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.eatm.entity.Attendance;
import com.eatm.entity.Attendance;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

@Component
public class Attendencedao {
	@Autowired
	EntityManager entityManager;

	
	@Autowired
	EntityTransaction entityTransaction;

	public Attendance saveAttendance(Attendance attendance) {
		entityTransaction.begin();
		entityManager.persist(attendance);
		entityTransaction.commit();
		return attendance;
	}

	public Attendance updateAttendance(Attendance attendance) {
		entityTransaction.begin();
		entityManager.merge(attendance);
		entityTransaction.commit();
		return attendance;
	}

	public Attendance deleteAttendance(Attendance attendance) {
		entityTransaction.begin();
		entityManager.remove(attendance);
		entityTransaction.commit();
		return attendance;
	}

	public Attendance findbyAttendanceId(int id) {
		return entityManager.find(Attendance.class, id);
	}

	public List<Attendance> findByAllAttendance() {
		Query query = entityManager.createQuery("SELECT a FROM Attendance a");
		List<Attendance> list = new ArrayList<Attendance>();
		if (list != null) {
			return list;
		} else
			return null;
	}

}
