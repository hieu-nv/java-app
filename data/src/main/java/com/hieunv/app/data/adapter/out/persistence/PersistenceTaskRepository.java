package com.hieunv.app.data.adapter.out.persistence;

import com.hieunv.app.core.task.Task;
import com.hieunv.app.core.task.TaskRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class PersistenceTaskRepository implements TaskRepository {
    @Override
    public List<Task> findAll() {
        return List.of(new Task(1L, "Persisted Task", "Retrieved from Data Module"));
    }
}
