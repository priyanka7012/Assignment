/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : Collection
 * @last modified on  : 07-03-2025
 * @last modified by  : Priyanka Kumari
**/
public with sharing class TestBatchOne implements DataBase.Batchable<SObject>{
    public DataBase.QueryLocator start(DataBase.BatchableContext bc){
        return DataBase.getQueryLocator([
            SELECT Id,Name FROM Account LIMIT 3
        ]);
    }
    public void execute(DataBase.BatchableContext bc,List<SObject> scope){

    }
    public void finish(DataBase.BatchableContext bc){

    }
}