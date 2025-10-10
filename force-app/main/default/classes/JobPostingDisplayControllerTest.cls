/**
 * @description       : This test class test DisplayJobController class by inserting data in Job__c
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
@isTest
public with sharing class JobPostingDisplayControllerTest {
    
    /**
    * @description :This is method that take form a data for this class 
    * @author Priyanka Kumari | 12-23-2024 
    **/
    @testSetup
    static void setup() {
        User usrObj = RecruiterTestHelper.returnUser('System Administrator');
        System.runAs(usrObj) {
            Position__c positionObj = RecruiterTestHelper.getPosition('Software Engineer');
            insert positionObj;
            Employment_Website__c websiteObj = RecruiterTestHelper.getemploymentWebsiteId();
            insert websiteObj;
            List<Job__c> jobsList = new List<Job__c>();
            for (Integer ele = 0; ele < 3; ele++) {
                Job__c jobObje = RecruiterTestHelper.getJob(positionObj.Id, 'Open',websiteObj.Id);
                jobsList.add(jobObje);
            }
            insert jobsList;
        }
    }

    /**
    * @description :This method handle GetJobRecords method of DisplayJobController class.
    * @author Priyanka Kumari | 12-23-2024 
    **/
    @isTest
    static void testGetJobRecords() {
        User usrObj = [SELECT ID,
                              Email 
                        FROM User 
                        WHERE Email='priyanka.kumari@cloudkaptan.com' 
                        LIMIT 1];
        System.runAs(usrObj ) {
            Test.startTest();
            List<Job__c> jobRecordsList = DisplayJobController.getJobRecords();
            Test.stopTest();
            System.assertNotEquals(null, jobRecordsList, 'Job records should not be null');
            System.assertEquals(true,jobRecordsList.size() > 0, 'There should be at least one job record');
          
        }
    }

    /**
    * @description :This method handle SearchJobRecord method of DisplayJobController class.
    * @author Priyanka Kumari | 12-23-2024 
    **/
    @isTest
    static void testSearchJobRecord() {
       User usrObj = [SELECT ID,
                              Email 
                        FROM User 
                        WHERE Email='priyanka.kumari@cloudkaptan.com' 
                        LIMIT 1];
        System.runAs(usrObj ) {
            Test.startTest();
            List<Job__c> jobRecordsList = DisplayJobController.searchJobRecord('IT');
            Test.stopTest();
            System.assertNotEquals(null, jobRecordsList, 'Job records should not be null');
            System.assertEquals(true,jobRecordsList.size() > 0, 'There should be at least one job record for department IT');
           
        }
    }

    /**
    * @description :This method handle SearchJobRecord method of  exception  part of DisplayJobController class.
    * @author Priyanka Kumari | 12-23-2024 
    **/
    @isTest
    static void testSearchJobRecordException() {
       User usrObj = [SELECT ID,
                              Email 
                        FROM User 
                        WHERE Email='priyanka.kumari@cloudkaptan.com' 
                        LIMIT 1];
        System.runAs(usrObj) {
            Test.startTest();
            List<Job__c> jobRecordsList = DisplayJobController.searchJobRecord('HR');
            Test.stopTest();
            System.assertEquals(null, jobRecordsList, 'There should be no job records for department HR');
        }
    }

    /**
    * @description :This method handle GetJobRecords method of  exception  part of DisplayJobController class.
    * @author Priyanka Kumari | 12-23-2024 
    **/
    @isTest
    static void testGetJobRecordsException() {
       User usrObj = [SELECT ID,
                              Email 
                        FROM User 
                        WHERE Email='priyanka.kumari@cloudkaptan.com' 
                        LIMIT 1];
        System.runAs(usrObj ) {
            List<Job__c> updateJobsList = [SELECT id, 
                                                  Status__c 
                                            FROM Job__c];
            for (Job__c job : updateJobsList) {
                job.Status__c = 'Close'; 
            }
            update updateJobsList;
            
            Test.startTest();
            List<Job__c> jobRecordsList = DisplayJobController.getJobRecords();
            Test.stopTest();
            System.assertEquals(null, jobRecordsList, 'There should be no open job records');
        }
    }
}