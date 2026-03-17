package com.hieunv.app.data.config;

import com.hieunv.app.core.task.TaskRepository;
import com.hieunv.app.data.adapter.out.persistence.PersistenceTaskRepository;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DataConfig {
    @Bean
    public TaskRepository taskRepository() {
        return new PersistenceTaskRepository();
    }
}
