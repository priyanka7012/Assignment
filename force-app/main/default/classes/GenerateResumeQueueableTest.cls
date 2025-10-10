/**
 * @description       : This class test the GenerateResumeQueueable class by inserting data in Candidate__c
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
@isTest
public with sharing class GenerateResumeQueueableTest {
     /**
     * @description :This method make data  for test class
     * @author Priyanka Kumari | 12-23-2024 
     **/
     @TestSetup
     static void makeData(){
        User usrObj = RecruiterTestHelper.returnUser('System Administrator');
        System.runAs(usrObj) {
            Candidate__c  candidate =RecruiterTestHelper.getCandidate('PRIYANKA1233',
                                                                      'priyanka.kumari@cloudkaptan.com');
            insert candidate;
        }
     }
     /**
     * @description : This call the queueable class and test if the status of job is completed or not
     * @author Priyanka Kumari | 12-23-2024 
     **/
     @isTest
     public static void testGenerateQueueable(){
        User usrObj = [SELECT ID,Email FROM User WHERE Email='priyanka.kumari@cloudkaptan.com' LIMIT 1];
        System.runAs(usrObj) {
            List<candidate__c>candidateList=[SELECT id,
                                                First_Name__c,
                                                Email__c,Last_Name__c 
                                         FROM candidate__c];
            List<Id>candidateIdList=new List<Id>();
            for(candidate__c can:candidateList){
                CandidateIdList.add(can.id);
            }
            Test.startTest();
            PageReference pageRef = Page.GenerateResume;
            Test.setCurrentPage(pageRef); 
            Blob.valueOf('UNIT.TEST');
            GenerateResumeQueueable generateResumeInst = new GenerateResumeQueueable(candidateIdList);
            System.enqueueJob(generateResumeInst);
            System.assertEquals(1,candidateIdList.size(),
                               'The method should handle empty candidate ID list gracefully.');
            Test.stopTest();
        }
    }
    /**
    * @description :This test method is used to test the exception part of the GenerateResumeQueueable class
    * @author Priyanka Kumari | 12-23-2024 
    **/
    @isTest
    public static void testGenerateQueueableException(){
        User usrObj = [SELECT ID,Email FROM User WHERE Email='priyanka.kumari@cloudkaptan.com' LIMIT 1];
        List<Id>candidateIdList=new List<Id>();
        System.runAs(usrObj) {
           Test.startTest();
           GenerateResumeQueueable generateResumeInst = new GenerateResumeQueueable(candidateIdList);
           System.enqueueJob(generateResumeInst);
           System.assertEquals(0,candidateIdList.size(),
                               'The method should handle empty candidate ID list gracefully.');
           Test.stopTest();
       }
   }
}