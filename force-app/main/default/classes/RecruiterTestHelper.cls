/**
 * @description       : This is test class that will form and give all test data for all test class
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-18-2025
 * @last modified by  : Priyanka Kumari
**/
public inherited sharing class RecruiterTestHelper {
   
    /**
    * @description :This method return one user .
    * @author Priyanka Kumari | 12-23-2024 
    * @param profileName 
    * @return User 
    **/
  public static User returnUser(String profileName) {
    Profile prof = [SELECT Id 
                    FROM Profile 
                    WHERE Name = :profileName
                    WITH SECURITY_ENFORCED 
                    LIMIT 1] ;
    String uniqueName = 'createTestUser' + DateTime.now().getTime();
    User userObj = new User(
      Alias = 'standt',
      Email = 'priyanka.kumari@cloudkaptan.com',
      EmailEncodingKey = 'UTF-8',
      LastName = 'Testing',
      LanguageLocaleKey = 'en_US',
      LocaleSidKey = 'en_US',
      ProfileId = prof.Id,
      TimeZoneSidKey = 'Australia/Sydney',
      UserName = uniqueName + '@test.com'
    );
    insert userObj;
    return userObj;
  }
  /**
  * @description :this method is return position object
  * @author Priyanka Kumari | 12-23-2024 
  * @param name 
  * @return Position 
  **/
  public static Position__c getPosition(String name){
    Position__c positionObj = new Position__c();
    positionObj.Name = name;
    positionObj.Job_Description__c='Software Engineering role for '+name;
    positionObj.Responsibility__c='Full stack developer';
    positionObj.Skill_Required__c='java,python';
    positionObj.Hiring_Manager__c=returnUser('System Administrator').Id;
    return positionObj;
  }
  /**
  * @description :this method is return Employment_Website__c object
  * @author Priyanka Kumari | 12-23-2024 
  * @return Employment_Website__c 
  **/
  public static Employment_Website__c getemploymentWebsiteId(){
    Employment_Website__c empWebsiteObj = new Employment_Website__c();
    empWebsiteObj.Name = 'LinkedIn';
    empWebsiteObj.Web_Address__c = 'https://example.com/jobs';
    return empWebsiteObj;
  }
  
  /**
  * @description :this method is return Job__c object
  * @author Priyanka Kumari | 12-23-2024 
  * @param positionId 
  * @param status 
  * @param employmentWebsiteId 
  * @return Job__c 
  **/
  public static Job__c getJob( Id positionId,String status,Id employmentWebsiteId){
    Job__c jobObj = new Job__c();
    jobObj.Position__c = positionId;
    jobObj.Status__c = status;
    jobObj.Posting_Date__c = Date.today();
    jobObj.department__c='IT';
    jobObj.Employment_Website__c = employmentWebsiteId;
    return jobObj;
  }

  /**
  * @description :This method is return Candidate__c object
  * @author Priyanka Kumari | 12-23-2024 
  * @param name 
  * @param email 
  * @return Candidate__c 
  **/
  public static Candidate__c getCandidate(String name,String email){
    Candidate__c candidateObj = new Candidate__c();
    candidateObj.First_Name__c = name;
    candidateObj.Last_Name__c = name+'sharma';
    candidateObj.Email__c = email;
    candidateObj.Company__c='CloudKaptan';
    return candidateObj;
  }

 
  /**
  * @description :This method return a new JobApplication object
  * @author Priyanka Kumari | 12-25-2024 
  * @param positionId 
  * @param candidateId 
  * @param lastModifiedDate 
  * @return Job_Application__c 
  **/
  public static  Job_Application__c getJobApplication( Id positionId,Id candidateId,DateTime lastModifiedDate){
    Job_Application__c jobApplicationObj = new Job_Application__c();
    jobApplicationObj.Candidate__c = candidateId;
    jobApplicationObj.Position__c = positionId;
    jobApplicationObj.Custom_Last_Modified_Date__c=lastModifiedDate;
    return jobApplicationObj;
  }
 
  /**
  * @description 
  * @author Priyanka Kumari | 12-24-2024 
  * @param name 
  * @param email 
  * @return Contact 
  **/
  public static Contact  getContact(String name,String email){
    Contact contactObj= new Contact();
    contactObj.FirstName = name;
    contactObj.LastName = name+'sharma';
    contactObj.Email = email;
    return contactObj;
  }
}
