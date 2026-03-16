package com.hieunv.app.data.adapter.out.persistence;

import com.hieunv.app.core.domain.model.Task;
import com.hieunv.app.core.domain.port.out.TaskRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

public class PersistenceTaskRepository implements TaskRepository {
    @Override
    public List<Task> findAll() {
        return List.of(new Task(1L, "Persisted Task", "Retrieved from Data Module"));
    }
}
