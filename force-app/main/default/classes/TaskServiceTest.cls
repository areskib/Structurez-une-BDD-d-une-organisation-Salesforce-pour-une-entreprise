@isTest
private class TaskServiceTest {

    @isTest
    static void testCreateTask() {
        Account acc = new Account(Name = 'Task Test Account');
        insert acc;

        Task t = new Task(
            Subject = 'Appel de suivi',
            WhatId = acc.Id,
            ActivityDate = Date.today(),
            Status = 'Not Started'
        );

        Test.startTest();
        TaskService.createTask(t);
        Test.stopTest();

        Task result = [SELECT Id, Subject FROM Task WHERE Id = :t.Id];
        System.assertEquals('Appel de suivi', result.Subject);
    }

    @isTest
    static void testGetTasks() {
        Account acc = new Account(Name = 'Task List Account');
        insert acc;
        insert new Task(
            Subject = 'Task List Test',
            WhatId = acc.Id,
            ActivityDate = Date.today(),
            Status = 'Not Started'
        );

        Test.startTest();
        List<Task> tasks = TaskService.getTasks();
        Test.stopTest();

        System.assert(!tasks.isEmpty(), 'La liste des Tasks ne devrait pas être vide.');
    }

    @isTest
    static void testGetTaskById() {
        Account acc = new Account(Name = 'Task ById Account');
        insert acc;
        Task t = new Task(
            Subject = 'Task ById Test',
            WhatId = acc.Id,
            ActivityDate = Date.today(),
            Status = 'Not Started'
        );
        insert t;

        Test.startTest();
        Task result = TaskService.getTaskById(t.Id);
        Test.stopTest();

        System.assertNotEquals(null, result, 'Une Task aurait dû être trouvée.');
        System.assertEquals('Task ById Test', result.Subject);
    }

    @isTest
    static void testUpdateTask() {
        Account acc = new Account(Name = 'Task Update Account');
        insert acc;
        Task t = new Task(
            Subject = 'Before Update Task',
            WhatId = acc.Id,
            ActivityDate = Date.today(),
            Status = 'Not Started'
        );
        insert t;

        t.Status = 'Completed';

        Test.startTest();
        TaskService.updateTask(t);
        Test.stopTest();

        Task result = [SELECT Status FROM Task WHERE Id = :t.Id];
        System.assertEquals('Completed', result.Status);
    }

    @isTest
    static void testDeleteTask() {
        Account acc = new Account(Name = 'Task Delete Account');
        insert acc;
        Task t = new Task(
            Subject = 'To Delete Task',
            WhatId = acc.Id,
            ActivityDate = Date.today(),
            Status = 'Not Started'
        );
        insert t;

        Test.startTest();
        TaskService.deleteTask(t.Id);
        Test.stopTest();

        List<Task> result = [SELECT Id FROM Task WHERE Id = :t.Id];
        System.assertEquals(0, result.size(), 'La Task aurait dû être supprimée.');
    }
}