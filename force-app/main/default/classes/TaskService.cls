public with sharing class TaskService {

    public static List<Task> getTasks() {
        return [SELECT Id, Subject, Status, ActivityDate, WhatId, WhoId, Description
                FROM Task ORDER BY ActivityDate DESC];
    }

    public static Task getTaskById(Id taskId) {
        List<Task> tasks = [SELECT Id, Subject, Status, ActivityDate, WhatId, WhoId, Description
                             FROM Task WHERE Id = :taskId];
        return tasks.isEmpty() ? null : tasks[0];
    }

    public static void createTask(Task t) {
        insert t;
    }

    public static void updateTask(Task t) {
        update t;
    }

    public static void deleteTask(Id taskId) {
        delete new Task(Id = taskId);
    }
}