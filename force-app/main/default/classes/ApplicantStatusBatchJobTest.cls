/**
 * @description       : This is test class of the ApplicantStatusBatchJob class and test every case
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-18-2025
 * @last modified by  : Priyanka Kumari
**/
@isTest
public with sharing class ApplicantStatusBatchJobTest {
    public static final String USER_EMAIL = 'priyanka.kumari@cloudkaptan.com';

    /**
    * @description :This method is used to create test data for test purpose
    * @author Priyanka Kumari | 12-25-2024 
    **/
    @TestSetup
    static void makeData(){
        User userObj=RecruiterTestHelper.returnUser('System Administrator');
        System.runAs(userObj){
            Position__c position=RecruiterTestHelper.getPosition('Developer_II');
            Candidate__c candidate=RecruiterTestHelper.getCandidate('priyanka',
                                                                   'priyanka.kumari@cloudkaptan.com');
            DateTime currentTime = DateTime.now(); 
            Job_Application__c jobApplicationOne=RecruiterTestHelper.getJobApplication(candidate.id,
                                                                                       position.id,
                                                                                       currentTime.addDays(-15));
            jobApplicationOne.status__c ='Interviewed';
            insert jobApplicationOne;

            Job_Application__c jobApplicationTwo=RecruiterTestHelper.getJobApplication(candidate.id,
                                                                                       position.id,
                                                                                       currentTime.addDays(-31));
            jobApplicationTwo.status__c='Applied';
            insert jobApplicationTwo;
    
            Job_Application__c jobApplicationThree=RecruiterTestHelper.getJobApplication(candidate.id,
                                                                                         position.id,
                                                                                         currentTime);
            jobApplicationTwo.status__c='Applied';
            jobApplicationThree.Not__c=true;
  
            insert jobApplicationThree;

            Job_Application__c jobApplicationFour=RecruiterTestHelper.getJobApplication(candidate.id,
                                                                                        position.id,
                                                                                        currentTime.addDays(-5));
            insert jobApplicationFour;
            
        }
    }

    /**
    * @description :This method is used to test every case of the ApplicantStatusBatchJob class
    * @author Priyanka Kumari | 12-25-2024 
    **/
    @isTest
    public static void testApplicationStatusBatch(){
        User usrObj = [SELECT ID,
                              Email 
                        FROM User 
                        WHERE Email=:USER_EMAIL limit 1];
        System.runAs(usrObj){
            Test.startTest();
            ApplicantStatusBatchJob batchJob=new ApplicantStatusBatchJob();
            Database.executeBatch(batchJob,200);
            Test.stopTest();
            List<Job_Application__c> jobApplicationsList = [SELECT name,
                                                                   Status__c, 
                                                                   Not__c 
                                                            FROM Job_Application__c];
            Job_Application__c jobApplicationOne = jobApplicationsList[0];
            System.assertEquals('Not Selected', jobApplicationOne.Status__c, 
                                'Status should remain Schedule Interviews.');

            Job_Application__c jobApplicationTwo = jobApplicationsList[1];
            System.assertEquals('Inactive', jobApplicationTwo.Status__c, 
                                'Status should be updated based on inactivity rule.');

            Job_Application__c jobApplicationThree = jobApplicationsList[2];
            System.assertEquals('Withdrawn', jobApplicationThree.Status__c, 
                                'Status should be updated to Not Selected.');

            Job_Application__c jobApplicationFour = jobApplicationsList[3];
            System.Assert.areEqual('New', jobApplicationFour.Status__c,
                                   'Status should be updated to None.');
        }      
    }
}