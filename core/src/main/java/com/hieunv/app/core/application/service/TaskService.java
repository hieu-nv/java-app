package com.hieunv.app.core.application.service;

import com.hieunv.app.core.domain.model.Task;
import com.hieunv.app.core.domain.port.in.GetTasksUseCase;
import org.springframework.stereotype.Service;
import java.util.List;

import com.hieunv.app.core.domain.port.out.TaskRepository;

@Service
public class TaskService implements GetTasksUseCase {
    private final TaskRepository taskRepository;

    public TaskService(TaskRepository taskRepository) {
        this.taskRepository = taskRepository;
    }

    @Override
    public List<Task> getAllTasks() {
        return taskRepository.findAll();
    }
}
