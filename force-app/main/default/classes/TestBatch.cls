public with sharing class TestBatch implements Database.Batchable<sObject> {
    public Boolean isPosition;

    public TestBatch(Boolean isPosition){
        this.isPosition = isPosition;
    }

    public Database.QueryLocator start(Database.BatchableContext scopbrae){
        String query;
        if (isPosition) {
            query = 'SELECT Id, Name FROM Account Where Name='+CustomConstants.STATUS;
        } else {
            query = 'SELECT Id, Name FROM Contact';
        }
        return Database.getQueryLocator(query);
    }

    public void execute(Database.BatchableContext scope, List<sObject> objectList){
        List<Account> accList = (List<Account>)objectList;
        for(Account acc : accList){
            System.debug('Account Id: ' + acc.Id);
        }
    }

    public void finish(Database.BatchableContext scope){
        System.debug('Batch Finished');
    }
}
