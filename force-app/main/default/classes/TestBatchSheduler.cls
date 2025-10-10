/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : Collection
 * @last modified on  : 06-30-2025
 * @last modified by  : Priyanka Kumari
**/
public with sharing class TestBatchSheduler  implements Schedulable{
    public void execute(SchedulableContext sc){
        TestBatch batch=new TestBatch();
        DataBase.executeBatch(batch,3);
    }
}