package com.hieunv.app.core.domain.port.out;

import com.hieunv.app.core.domain.model.Task;
import java.util.List;

public interface TaskRepository {
    List<Task> findAll();
}
