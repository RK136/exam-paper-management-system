package com.exam.service;

import com.exam.entity.Subject;
import org.springframework.stereotype.Service;

import java.util.List;
@Service
public interface SubjectService {
    List<Subject> findAll();
}