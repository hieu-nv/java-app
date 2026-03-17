package com.hieunv.app.api.task;

import com.hieunv.app.core.task.Task;
import com.hieunv.app.core.task.GetTasksUseCase;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.List;

@RestController
public class TaskController {
    private final GetTasksUseCase getTasksUseCase;

    public TaskController(GetTasksUseCase getTasksUseCase) {
        this.getTasksUseCase = getTasksUseCase;
    }

    @GetMapping("/tasks")
    public List<Task> getTasks() {
        return getTasksUseCase.getAllTasks();
    }
}
