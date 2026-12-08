package com.doctorapp.dao;

import java.util.List;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.doctorapp.model.Doctor;
@Repository
public class DoctorDAO {
	private JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public int save(Doctor d) {
		String sql = "INSERT INTO doctors(name,specialist,email,city,country) VALUES(?,?,?,?,?)";
		return jdbcTemplate.update(sql, d.getName(), d.getSpecialist(), d.getEmail(), d.getCity(), d.getCountry());
	}

	public List<Doctor> findAll() {
		return jdbcTemplate.query("SELECT * FROM doctors ORDER BY doctorId DESC", new BeanPropertyRowMapper<>(Doctor.class));
	}

	public Doctor findById(int id) {
		List<Doctor> rows = jdbcTemplate.query("SELECT * FROM doctors WHERE doctorId=?",
				new BeanPropertyRowMapper<>(Doctor.class), id);
		return rows.isEmpty() ? null : rows.get(0);
	}

	public int update(Doctor d) {
		String sql = "UPDATE doctors SET name=?, specialist=?, email=?, city=?, country=? WHERE doctorId=?";
		return jdbcTemplate.update(sql, d.getName(), d.getSpecialist(), d.getEmail(), d.getCity(), d.getCountry(),
				d.getId());
	}

	public int delete(int id) {
		return jdbcTemplate.update("DELETE FROM doctors WHERE doctorId=?", id);
	}
}
