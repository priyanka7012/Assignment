/**
 * @description       : This is trigger used when new candidate is inserted into Cndidate Object 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 12-25-2024
 * @last modified by  : Priyanka Kumari
**/
trigger CandidateTrigger on Candidate__c (before insert) {
     new CandidateTriggerHandler().execute();
      
}