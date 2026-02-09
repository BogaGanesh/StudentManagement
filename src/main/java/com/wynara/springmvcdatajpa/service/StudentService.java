package com.wynara.springmvcdatajpa.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.wynara.springmvcdatajpa.entity.Student;
import com.wynara.springmvcdatajpa.repository.StudentRepository;

@Service
public class StudentService {

	StudentRepository repository;

	public StudentService(StudentRepository repository) {
		this.repository = repository;
	}

	public void save(Student s) {
		repository.save(s);
	}

	public Student get(Integer id) {
		return repository.findById(id).orElse(null);
	}

	public List<Student> getAll() {
		return repository.findAll();
	}

	public void delete(Integer id) {
		repository.deleteById(id);
	}
}
