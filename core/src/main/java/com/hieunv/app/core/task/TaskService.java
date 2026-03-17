package com.hieunv.app.core.task;


import org.springframework.stereotype.Service;
import java.util.List;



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
