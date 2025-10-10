/**
 * @description       : The class is used to fetch the data from the Job_Application__c object. 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 12-15-2024
 * @last modified by  : Priyanka Kumari
**/
public with sharing class DisplayCandidateController{
  
    /**
    * @description 
    * @author Priyanka Kumari | 12-15-2024 
    * @return List<Job_Application__c> 
    **/
    @AuraEnabled(cacheable=true)
    public static List<Job_Application__c> getJobRecords() {
     list<Job_Application__c > jobApplicationList = [SELECT Id,
                                                             Job_Title__c,
                                                             Department__c,
                                                             Location__c,
                                                             Number_of_Open_Postion__c,	
                                                             Posting_Date__c 
                                                    FROM Job_Application__c 
                                                    WITH SECURITY_ENFORCED limit 20];
    return jobApplicationList;
   }

   /**
   * @description :The method is used to fetch the data from Job_Application__c object based on filter
   * @author Priyanka Kumari | 12-06-2024 
   * @param department 
   * @return List<Job_Application__c> 
   **/
  @AuraEnabled(cacheable=true)
   public static List<Job_Application__c> searchJobRecord(String department) {
    list<Job_Application__c > jobApplicationList = [SELECT   Id,
                                                            Job_Title__c,
                                                            Department__c,
                                                            Location__c,
                                                            Number_of_Open_Postion__c,	
                                                            Posting_Date__c 
                                                    FROM  Job_Application__c 
                                                    WHERE Department__c=:department 
                                                    WITH SECURITY_ENFORCED ];
   return jobApplicationList;
  }
}