/**
 * @description       : This class test the PositionTriggerHandler class by inserting data in Position__c
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/

@isTest
public with sharing class PositionTriggerHandlerTest {
    /**
    * @description :This method create data for that test class
    * @author Priyanka Kumari | 12-24-2024 
    **/
    @TestSetup
    static void makeData(){
        User userObj=RecruiterTestHelper.returnUser('System Administrator');
        System.runAs(userObj){
            Contact contactObj=RecruiterTestHelper.getContact('priyanka',
                                                             'priyanka.kumari@cloudkaptan.com');
            insert contactObj;
            List<Candidate__c>candaidateList=new List<Candidate__c>();
            List<Job_Application__c>jobApplicationList=new List<Job_Application__c>();
            List<Position__c> positionList = new List<Position__c>();
            for(Integer element=0;element<4;element++){
                Position__c positionObj=RecruiterTestHelper.getPosition('Test'+element);
                Candidate__c candidateObj=RecruiterTestHelper.getCandidate('Candidate'+element, 'candidate'+element+'@test.com');
                candidateObj.contact__c=contactObj.id;
                candaidateList.add(candidateObj);
                positionList.add(positionObj);
            }
            insert positionList;
            insert candaidateList;
            for(Integer element=0;element<4;element++){
                DateTime currentTime = DateTime.now(); 
                Job_Application__c jobApplication=
                        RecruiterTestHelper.getJobApplication(positionList[element].Id, 
                                                              candaidateList[element].Id,
                                                              currentTime.addDays(-31));
                jobApplicationList.add(jobApplication);
            }
            insert jobApplicationList;
        }
    }
    /**
    * @description :This method Update Position and test that PositionUpdate of PositionTriggerHandler class is working or not
    * @author Priyanka Kumari | 12-24-2024 
    **/
    @isTest
    public static void testPositionUpdate(){
        User userObj = [SELECT ID,
                               Email 
                        FROM User 
                        WHERE Email='priyanka.kumari@cloudkaptan.com' 
                        LIMIT 1];
        System.runAs(userObj){
            List<Position__c> positionList=[SELECT Id,Name FROM Position__c];
            for(Position__c  positionObj:positionList){
                positionObj.Name='Test';
                positionObj.Job_Description__c='test discription';
                positionObj.Responsibility__c='test responsibility';
                positionObj.Skill_Required__c='test skill';
                positionObj.Hiring_Manager__c=userObj.Id;
            }
            Test.startTest();
            update positionList;
            TEST.stopTest();
            List<Position__c> positionListNew=[SELECT Id,Name FROM Position__c];
            System.Assert.areEqual(4, positionListNew.size(), 'Position size should be 4');
        }
    }
    /**
    * @description :This method Update Position and test that PositionUpdate of PositionTriggerHandler class is working or not
    * @author Priyanka Kumari | 12-24-2024 
    **/
    @isTest
    public static void testPositionUpdateException(){
        User userObj = [SELECT ID,
                               Email 
                        FROM User 
                        WHERE Email='priyanka.kumari@cloudkaptan.com' 
                        LIMIT 1];
        System.runAs(userObj){
            List<Position__c> positionList=[SELECT Id,Name FROM Position__c limit 4];
            for(Position__c positionObj:positionList){
                positionObj.Name='Test33';
            }
            Test.startTest();
            update positionList;
            TEST.stopTest();
            List<Position__c> positionListNew=[SELECT Id,Name FROM Position__c];
            System.Assert.areEqual(4, positionListNew.size(), 'Position size should be 4');
        }
    }
}