/**
 * @description       : 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-16-2025
 * @last modified by  : Priyanka Kumari
**/
@isTest
private class CandidateEmailHandlerTest {
     // Helper method to create test candidates
     private static List<Candidate__c> createTestCandidates(Integer count) {
        List<Candidate__c> candidates = new List<Candidate__c>();
        for (Integer candidateItem = 0; candidateItem< count; candidateItem++) {
            Candidate__c candidateOne = new Candidate__c();
            candidateOne.First_Name__c = 'Candidate ' + candidateItem;  
            candidateOne.Email__c = 'priyanka@123.com';  
            candidates.add(candidateOne); 
        }
        return candidates;
    }

    @isTest
    public static void testSendWelcomeEmail() {
        // Create 5 test candidates
       List<Candidate__c> testCandidates = createTestCandidates(5);
        
        // Start test context
        Test.startTest();
        
        // Trigger will fire automatically when candidates are inserted
        insert testCandidates;
        
        Test.stopTest(); 
      
        
        
    }
    @isTest
    public static void testSendWelcomeEmailOne() {
        // Create 5 test candidates
       List<Candidate__c> testCandidates = createTestCandidates(0);
        
        // Start test context
        Test.startTest();
        
        // Trigger will fire automatically when candidates are inserted
        insert testCandidates;
        
        Test.stopTest(); 
      
        
        
    }

}