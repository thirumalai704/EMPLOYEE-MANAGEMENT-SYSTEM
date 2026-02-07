package com.eatm.dao;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.eatm.entity.Task;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

@Component
public class Taskdao {

	@Autowired
	EntityManager entityManager;

	@Autowired
	EntityTransaction entityTransaction;

	public Task saveTask(Task task) {
		entityTransaction.begin();
		entityManager.persist(task);
		entityTransaction.commit();
		return task;
	}

	public Task updateTask(Task task) {
		entityTransaction.begin();
		entityManager.merge(task);
		entityTransaction.commit();
		return task;
	}

	public Task deleteTask(Task task) {
		entityTransaction.begin();
		entityManager.remove(task);
		entityTransaction.commit();
		return task;
	}

	public Task findbyTaskId(int id) {
		return entityManager.find(Task.class, id);
	}

	public List<Task> findByAllTask() {
		Query query = entityManager.createQuery("SELECT a FROM Task a");
		List<Task> list = new ArrayList<Task>();
		if (list != null) {
			return list;
		} else
			return null;
	}

}
