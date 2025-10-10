public with sharing class SchedulJobTwo implements Schedulable {
   public void execute(SchedulableContext sc){
    TestBatchOne batch=new TestBatchOne();
    DataBase.executeBatch(batch);
   }
}