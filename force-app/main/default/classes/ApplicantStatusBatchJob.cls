/**
 * @description       : This Batch take all  Job Application and update status of the candidate
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
public class ApplicantStatusBatchJob implements Database.Batchable<SObject> {
    private static final String INACTIVE_APPLICANT_RULE = 'Inactive Applicant Rule';
    private static final String APPLICATION_WITHDRAWN_RULE = 'Application Withdrawn Rule';
    private static final String NOT_SELECTED_AFTER_INTERVIEW_RULE = 'NotSelectedAfterInterviewRule';
    private static final String WITHDRAWN='Withdrawn';
    private static final String NOT_SELECTED='Not Selected';
    private static final String INACTIVE='Inactive';
    /**
    * @description :This start method query all the 
    * @author Priyanka Kumari | 12-24-2024 
    * @param context 
    * @return Database.QueryLocator 
    **/
    public Database.QueryLocator start(Database.BatchableContext context) {
        return Database.getQueryLocator([SELECT ID, 
                                                Name, 
                                                Not__c,
                                                Custom_Last_Modified_Date__c,
                                                LastModifiedDate, 
                                                Status__c                                         
                                        FROM Job_Application__c
                                        WHERE Status__c <>:WITHDRAWN
                                        AND status__c <>:NOT_SELECTED
                                        AND status__c <>:INACTIVE
                                        WITH SECURITY_ENFORCED]);
    }
    /**
    * @description :This method check status of each applicant and update tha status of the applicant and rule defined in metadata
    * @author Priyanka Kumari | 12-24-2024 
    * @param context 
    * @param scope 
    **/
    public void execute(Database.BatchableContext context, List<Job_Application__c> scope) {
        List<Job_Application__c> applicantsToUpdateList = new List<Job_Application__c>();
        Map<String, ApplicantStatusRule_mdt__mdt> ruleNameVsrulesMap = new Map<String, ApplicantStatusRule_mdt__mdt>();
        try {
            checkForNull(scope);
            // Retrieve all rules
            applicantMetaDataMap(ruleNameVsrulesMap);
            // Process each applicant in the batch
            for (Job_Application__c applicant : scope) {
                if(!Test.isRunningTest()){
                    applicant.Custom_Last_Modified_Date__c=applicant.LastModifiedDate;
                }
                if (ruleNameVsrulesMap.containsKey(INACTIVE_APPLICANT_RULE) && 
                    (Date.today().daysBetween(applicant.Custom_Last_Modified_Date__c.date()))*-1 >= 
                    ruleNameVsrulesMap.get(INACTIVE_APPLICANT_RULE).DaysSinceLastActivity__c &&
                    applicant.Not__c == ruleNameVsrulesMap.get(INACTIVE_APPLICANT_RULE).Candidate_no_longer_interested__c &&  
                    applicant.Status__c ==ruleNameVsrulesMap.get(INACTIVE_APPLICANT_RULE).CurrentStatus__c)  {

                    applicant.Status__c = ruleNameVsrulesMap.get(INACTIVE_APPLICANT_RULE).NewStatus__c;
                    applicantsToUpdateList.add(applicant);
                }
                // Check for Applicant Withdrawn Rule
                checkForApplicantWithdrawnRule(applicant, 
                                               applicantsToUpdateList, 
                                               ruleNameVsrulesMap);    
            }
            // Update the applicants
                update applicantsToUpdateList;
            
        } catch (Exception ex) {
            ExceptionUtil.log(ApplicantStatusBatchJob.class.getName(), ex.getMessage(), 
                              CustomConstants.CLASS_MESSAGE);
        }
    }

    /**
    * @description :This method update status of withdraw rule and not selected after interview rule
    * @author Priyanka Kumari | 12-24-2024 
    * @param applicant 
    * @param applicantsToUpdateList 
    * @param ruleNameVsrulesMap 
    **/
    public static void checkForApplicantWithdrawnRule(Job_Application__c applicant, 
                                                      List<Job_Application__c> applicantsToUpdateList, 
                                                      Map<String, ApplicantStatusRule_mdt__mdt> ruleNameVsrulesMap) {
        if (ruleNameVsrulesMap.containsKey(NOT_SELECTED_AFTER_INTERVIEW_RULE) && 
            (Date.today().daysBetween(applicant.Custom_Last_Modified_Date__c.date()))*-1  >= 
            ruleNameVsrulesMap.get(NOT_SELECTED_AFTER_INTERVIEW_RULE).DaysSinceInterview__c &&
            applicant.Not__c == ruleNameVsrulesMap.get(NOT_SELECTED_AFTER_INTERVIEW_RULE).Candidate_no_longer_interested__c && 
            applicant.Status__c ==ruleNameVsrulesMap.get(NOT_SELECTED_AFTER_INTERVIEW_RULE).CurrentStatus__c) {

            applicant.Status__c =ruleNameVsrulesMap.get(NOT_SELECTED_AFTER_INTERVIEW_RULE).NewStatus__c;
            applicantsToUpdateList.add(applicant);
        } 
        else if (ruleNameVsrulesMap.containsKey(APPLICATION_WITHDRAWN_RULE) && 
                 applicant.Not__c == ruleNameVsrulesMap.get(APPLICATION_WITHDRAWN_RULE).Candidate_no_longer_interested__c) {

            applicant.Status__c = ruleNameVsrulesMap.get(APPLICATION_WITHDRAWN_RULE).NewStatus__c;
            applicantsToUpdateList.add(applicant);
        }
    }
    /**
    * @description :This is finish method
    * @author Priyanka Kumari | 12-24-2024 
    * @param context 
    **/
    public void finish(Database.BatchableContext context) {
        return;
    }
    /**
    * @description :This method check null value
    * @author Priyanka Kumari | 12-24-2024 
    * @param scope 
    **/
    public static void checkForNull(List<Job_Application__c> scope) {
        if (scope == null || scope.isEmpty()) {
            throw new CustomException(CustomMessageConstants.JOB_APPLICATION_EMPTY);
        }
    }
    /**
    * @description :This method retrive all the meta data and map this data into map into ruleNameVsrulesMap
    * @author Priyanka Kumari | 12-25-2024 
    * @param ruleNameVsrulesMap 
    **/
    public static void applicantMetaDataMap(Map<String,ApplicantStatusRule_mdt__mdt> ruleNameVsrulesMap) {
        List<ApplicantStatusRule_mdt__mdt> rulesList = ApplicantStatusRule_mdt__mdt.getAll().values();
        for (ApplicantStatusRule_mdt__mdt rule : rulesList) {
            ruleNameVsrulesMap.put(rule.RuleName__c, rule);
        }
    }
}