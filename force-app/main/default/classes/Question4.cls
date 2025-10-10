public class Question4 {
    public static List<Task> fun() {
        List<genesis__Applications__c> appList = [SELECT Id FROM genesis__Applications__c];
        System.debug(appList);
        List<Task>taskList=new List<Task>();
        if (!appList.isEmpty()) {
            taskList = [SELECT  Status FROM Task WHERE WhatId IN :appList AND Status != 'Completed'];
            System.debug(taskList);
            if(taskList.isEmpty())
            {
                for(Task t:taskList)
                {
                    t.Status='Completed';
                }
                update taskList;
            }
        }
        return taskList;
    }
}