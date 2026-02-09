package com.wynara.springmvcdatajpa.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.wynara.springmvcdatajpa.entity.Student;

public interface StudentRepository extends JpaRepository<Student,Integer> {
	
	Student findByName(String name);

}