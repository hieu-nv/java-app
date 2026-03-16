package com.hieunv.app.core.domain.port.in;

import com.hieunv.app.core.domain.model.Task;
import java.util.List;

public interface GetTasksUseCase {
    List<Task> getAllTasks();
}
