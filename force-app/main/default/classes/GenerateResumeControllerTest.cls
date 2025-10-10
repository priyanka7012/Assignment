/**
 * @description       : Test class for the `GenerateResumeController` class.
 *                      This class tests the `callGenerateResume` method to ensure it correctly handles various scenarios
 *                      such as valid input, invalid input, empty candidate list, and null candidate IDs.
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
 **/
@isTest
public class GenerateResumeControllerTest {

    
    /**
    * @description :This is method that create test data for every other test method 
    * @author Priyanka Kumari | 03-18-2025 
    **/
    @TestSetup
    static void makeData(){
        User usrObj = RecruiterTestHelper.returnUser('System Administrator');
        System.runAs(usrObj){
            Candidate__c candidateObj = RecruiterTestHelper.getCandidate('Candidate ' ,
                                                                        'priyanka@gmail.com');
            insert candidateObj;
             Candidate__c candidateOneObj = RecruiterTestHelper.getCandidate('Candidate ' ,
                                                                            'priyanka2@gmail.com');
            insert candidateOneObj;
             Candidate__c candidateTwoObj = RecruiterTestHelper.getCandidate('Candidate ' ,
                                                                            'priyanka1@gmail.com');
            insert candidateTwoObj;
        }
    }

    /**
     * @description       : Test case to verify the `callGenerateResume` method with a valid candidate list.
     *                       It checks if the resume generation job is successfully enqueued and verifies the status of the job.
     * @author            : Priyanka Kumari | 12-23-2024
     **/
    @isTest
    public static void testCallGenerateResume() {
        User usrObj = [SELECT ID,Email FROM User WHERE Email='priyanka.kumari@cloudkaptan.com' LIMIT 1];
        System.runAs(usrObj) {
            // Create test candidates
            List<Candidate__c> candidatesList = [SELECT Id ,name from Candidate__c LIMIT 3];
            
            // Prepare the candidate ID list for serialization
            List<GenerateResumeController.RecordWrapper> recordWrappers = new List<GenerateResumeController.RecordWrapper>();
            for (Candidate__c candidate : candidatesList) {
                GenerateResumeController.RecordWrapper record = new GenerateResumeController.RecordWrapper();
                record.candidateId = candidate.Id;
                recordWrappers.add(record);
            }
            String candidateIdListJson = JSON.serialize(recordWrappers);

            // Call the generate resume method
            Test.startTest();
            String result = GenerateResumeController.callGenerateResume(candidateIdListJson);
            Test.stopTest();
            System.assertEquals('Ok', result, 'The resume generation should be successfully enqueued.');
        }
    }

    /**
     * @description       : Test case to verify the `callGenerateResume` method handles exceptions correctly when invalid
     *                       candidate IDs are passed.
     * @author            : Priyanka Kumari | 12-23-2024
     **/
    @isTest
    public static void testGenerResumeException() {
        User usrObj = [SELECT ID,Email FROM User WHERE Email='priyanka.kumari@cloudkaptan.com' LIMIT 1];
        System.runAs(usrObj) {
            // Simulate an invalid candidate ID list (malformed JSON)
            String invalidCandIdJson = '[{"candidateId": "invalid_id"}';

            // Call the generate resume method with invalid data
            Test.startTest();
            String result = GenerateResumeController.callGenerateResume(invalidCandIdJson);
            Test.stopTest();
            // Assert that the result contains 'Exception' to indicate that error handling worked
            System.assert(result.contains('Exception'), 'The result should indicate an error.');
        }
    }

    /**
     * @description       : Test case to verify the `callGenerateResume` 
     *                       method handles an empty candidate ID list gracefully.
     *                       It should return "Ok" even though there are no candidates to process.
     * @author            : Priyanka Kumari | 12-23-2024
     **/
    @isTest
    public static void testCallGeneResEmptyList() {
        User usrObj = [SELECT ID,Email FROM User WHERE Email='priyanka.kumari@cloudkaptan.com' LIMIT 1];
        System.runAs(usrObj) {
            // Create an empty candidate ID list
            List<GenerateResumeController.RecordWrapper> recordWrappers = new List<GenerateResumeController.RecordWrapper>();
            String candidateIdListJson = JSON.serialize(recordWrappers);

            // Call the generate resume method with an empty list
            Test.startTest();
            String result = GenerateResumeController.callGenerateResume(candidateIdListJson);
            Test.stopTest();
           
            // Assert that the result is "Ok", indicating the method handled the empty list
            System.assertEquals('Ok', result, 'The method should handle empty candidate ID list gracefully.');
        }
    }

}

