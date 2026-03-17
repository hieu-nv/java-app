package com.hieunv.app.core.task;


import java.util.List;

public interface TaskRepository {
    List<Task> findAll();
}
