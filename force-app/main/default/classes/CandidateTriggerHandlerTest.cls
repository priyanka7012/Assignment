/**
 * @description       : This class test class of the candidate trigger handler class and test every case
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
@isTest
public with sharing class CandidateTriggerHandlerTest {
    public static final String USER_EMAIL = 'priyanka.kumari@cloudkaptan.com';
    /**
    * @description :This is a make data function that make a data
    * @author Priyanka Kumari | 03-12-2025 
    **/
    @TestSetup
    static void makeData(){
        User usrObj = RecruiterTestHelper.returnUser('System Administrator');
        System.runAs(usrObj){
            Candidate__c candidateObj = RecruiterTestHelper.getCandidate('Candidate ' ,
                                                                        'priyanka@gmail.com');
            insert candidateObj;
        }
    }
    /**
    * @description :This method is used to test the sendWelcomeEmail method of CandidateTriggerHandler class
    * @author Priyanka Kumari | 12-24-2024 
    **/
    @isTest
    public static void  sendWelcomeEmailTest(){
        User usrObj = [SELECT ID,
                              Email 
                        FROM User 
                        WHERE Email=:USER_EMAIL LIMIT 1];
        System.runAs(usrObj){
            List<Candidate__c> candidatesToInsertList  = [SELECT ID,
                                                                 NAME 
                                                          FROM Candidate__c];
            Test.startTest();
            CandidateTriggerHandler.sendWelcomeEmail(candidatesToInsertList);
            List<Candidate__c>candidateList=[SELECT ID,
                                                   NAME 
                                            FROM Candidate__c ];
            System.Assert.areEqual(1, candidateList.size(), 'Candidate should be inserted');
            Test.stopTest();
        }
    }
    /**
    * @description :This method is used to test the sendWelcomeEmail method of  exception part of CandidateTriggerHandler class
    * @author Priyanka Kumari | 12-24-2024 
    **/
    @isTest
    public static void  sendWelcomeEmailExceptionTest(){
        User usrObj = [SELECT ID,Email FROM User WHERE Email=:USER_EMAIL LIMIT 1];
        System.runAs(usrObj){
             List<Candidate__c> candidatesToInsertList = new  List<Candidate__c>();
             Test.startTest();
             CandidateTriggerHandler.sendWelcomeEmail(candidatesToInsertList );
             List<Candidate__c>candidateList=[SELECT ID,
                                                     NAME 
                                              FROM Candidate__c
                                              WHERE ID IN :candidatesToInsertList ];
            System.Assert.areEqual(0, candidateList.size(), 'Candidate should be inserted');
            Test.stopTest();
        }
    } 
    /**
    * @description :This is method that test exception of contact.By making contact empty
    * @author Priyanka Kumari | 03-12-2025 
    **/
    @isTest
    public static void nullCheckContactExceptionTest(){
        User usrObj = [SELECT ID,Email FROM User WHERE Email=:USER_EMAIL LIMIT 1];
        System.runAs(usrObj){
            try{
                List<contact> contactList=new List<contact>();
                Test.startTest();
                CandidateTriggerHandler.nullCheckContact(contactList);
                Test.stopTest();
            }catch(Exception exObj){
              System.Assert.areEqual('No contact is found for Candidate',exObj.getMessage(),
                                    'Exception occur when contact is empty');
            }
        }
    }   
}