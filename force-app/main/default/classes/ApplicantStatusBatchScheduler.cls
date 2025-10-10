/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 12-14-2024
 * @last modified by  : Priyanka Kumari
**/
global  with sharing class ApplicantStatusBatchScheduler implements Schedulable {
    /**
    * @description 
    * @author Priyanka Kumari | 12-14-2024 
    * @param context
    **/
    global void execute(SchedulableContext context) {
        ApplicantStatusBatchJob batchJob = new ApplicantStatusBatchJob();
        Database.executeBatch(batchJob, 200); 
    }
}