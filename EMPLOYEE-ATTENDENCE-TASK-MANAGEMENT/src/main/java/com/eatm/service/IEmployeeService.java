package com.eatm.service;

import java.util.List;

import com.eatm.dto.Addressdto;
import com.eatm.dto.Attendencedto;
import com.eatm.dto.Employeedto;
import com.eatm.dto.Taskdto;
import com.eatm.entity.Attendance;
import com.eatm.entity.Employee;

public interface IEmployeeService {
      String registerEmployee(Employeedto employeedto,Addressdto addressdto);
      String registerDeveloper(Employeedto employeedto,Addressdto addressdto);
      String loginEmployee(String email , String password);
      String createTask(Taskdto taskdto);
      String assignTask(Employeedto employeedto , Taskdto taskdto);
      String getAllEmployeeWithTask();
      String deleteDeveloper(Employeedto employeedto);
      String updateDetails(Employeedto employeedto);
      String changeTask(Taskdto taskdto);
      String logoutEmp(Attendencedto attendencedto);
}
