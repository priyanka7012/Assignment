/**
 * @description       : The class is used to fetch the data from the Job_Application__c object. 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
public with sharing class JobPostingDisplayController {
  private static final String OPEN='Open';
    /**
    * @description :The method is used to fetch the data from the Job_Application__c object
    * @author Priyanka Kumari | 12-21-2024 
    * @return List<Job__c> 
    **/
    @AuraEnabled(cacheable=true)
    public static List<Job__c> getJobRecords() {
      try{
        list<Job__c> jobPostingList = [SELECT id ,
                                                Position__r.name ,
                                                Department__c,
                                                Location__c,
                                                Status__c,
                                                Number_of_Open_Positions__c,
                                                Posting_Date__c 
                                        FROM  Job__c  
                                        WHERE Status__c=:OPEN
                                        WITH SECURITY_ENFORCED];
        if(jobPostingList.isEmpty() || jobPostingList.size()==0){
          throw new CustomException(CustomMessageConstants.JOB_POSTING_NOT_FOUND);
        }
        return jobPostingList;
      }catch(Exception exObje){
        ExceptionUtil.log(DisplayJob.class.getName(),exObje.getMessage(),
                          CustomConstants.CLASS_MESSAGE);
      }
      return null;
    }

   /**
   * @description :The method is used to fetch the data from Job_Application__c object based on filter
   * @author Priyanka Kumari | 12-06-2024 
   * @param department 
   * @return List<Job__c> 
   **/
  @AuraEnabled(cacheable=true)
   public static List<Job__c> searchJobRecord(String department) {
    try{
      list<Job__c> jobPostingList = [SELECT id ,
                                              Position__r.name , 
                                              Department__c,
                                              Location__c,
                                              Status__c,
                                              Number_of_Open_Positions__c,
                                              Posting_Date__c 
                                      FROM  Job__c  
                                      WHERE Status__c=:OPEN and department__c=:department
                                      WITH SECURITY_ENFORCED];
    if(jobPostingList.isEmpty() || jobPostingList.size()==0){
      throw new CustomException(CustomMessageConstants.JOB_POSTING_NOT_FOUND);
    }
    return jobPostingList;
    }catch(Exception exObje){
      ExceptionUtil.log(DisplayJob.class.getName(),exObje.getMessage(),
                        CustomConstants.CLASS_MESSAGE);
    }
    return null;
  }
}