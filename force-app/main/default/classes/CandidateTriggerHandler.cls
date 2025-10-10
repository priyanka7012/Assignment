/**
 * @description       :  This Class send Email new create  candidate 
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
public without sharing class CandidateTriggerHandler extends ExtendedTriggerHandler {
    public static final String CANDIDATE_WELCOME_TEMPLATE='Candidate_Welcome_Template';
    public static final String CANDIDATE_FIRST_NAME='{!Candidate__c.First_Name__c}';
    public static final String CANDIDATE_COMPANY_NAME='{!Candidate__c.Company__c}';
    List<Candidate__c> candidateList;
    
    /**
    * @description :This is contructor that is initialize the List
    * @author Priyanka Kumari | 02-09-2025 
    **/
    public CandidateTriggerHandler(){
        candidateList = (List<Candidate__c>)Trigger.new; 
    }
    /**
    * @description :This take argument of trigger.new and and send email to that candidate
    * @author Priyanka Kumari | 12-23-2024 
    * @param newCandidatesList 
    **/
    public static void sendWelcomeEmail(List<Candidate__c> newCandidatesList) {
        List<Messaging.SingleEmailMessage> emailsToSendList= new List<Messaging.SingleEmailMessage>();
        List<EmailTemplate> templatesList = [SELECT Id,
                                                    HtmlValue 
                                                FROM EmailTemplate 
                                                WHERE DeveloperName=:CANDIDATE_WELCOME_TEMPLATE
                                                WITH SECURITY_ENFORCED LIMIT 1];
        try {
            if (templatesList.isEmpty()|| newCandidatesList.size()==0) {
                throw new CustomException(CustomMessageConstants.MESSAGE_NOT_SEND);
            }
            String body = templatesList[0].HtmlValue;
            for (Candidate__c candidateObj : newCandidatesList) {
                body = body.replace(CANDIDATE_FIRST_NAME, candidateObj.First_Name__c);
                body= body.replace(CANDIDATE_COMPANY_NAME, candidateObj.Company__c);
                if (!String.isBlank(candidateObj.Email__c )) {
                    Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                    mail.setToAddresses(new String[] { candidateObj.Email__c });
                    mail.setTemplateId(templatesList[0].Id);
                    mail.setWhatId(candidateObj.Id);
                    mail.setTargetObjectId(candidateObj.Contact__c);
                    mail.setHtmlBody(body);
                    emailsToSendList.add(mail);
                }
            }
            // Send the emails in bulk
            if (emailsToSendList.isEmpty()) {
                throw new CustomException(CustomMessageConstants.MESSAGE_EMPTY);
            }   
            Messaging.sendEmail(emailsToSendList);
        } catch (Exception exObje) {
            ExceptionUtil.log(CandidateTriggerHandler.class.getName(),
                              exObje.getMessage(),CustomConstants.CLASS_MESSAGE);
        }
    }

    /**
    * @description :This is override from triggerHandler and create new contact for every new candidate and insert that new candidate
    * @author Priyanka Kumari | 12-23-2024 
    **/
    public override void beforeInsert() {
        List<Contact> contactsToInsert = new List<Contact>(); 
        List<Candidate__c> candidatesToUpdate = new List<Candidate__c>();
        Map<Id, Contact> candidateToContactMap = new Map<Id, Contact>(); 
        try{
            if(candidateList.isEmpty()){
                throw new CustomException(CustomMessageConstants.CANDIDATE_EMPTY);
            }
            for (Candidate__c candidateObj : candidateList) {
                if (!String.isBlank(candidateObj.Email__c) ) {
                    Contact newContact = new Contact(
                        FirstName = candidateObj.First_Name__c,  
                        LastName = candidateObj.Last_Name__c,    
                        Email = candidateObj.Email__c
                    );        
                    contactsToInsert.add(newContact);
                    candidateToContactMap.put(candidateObj.Id, newContact); 
                }
            }
            nullCheckContact(contactsToInsert);
            insert  AS User contactsToInsert;
            for (Candidate__c candidateObj : candidateList) {
                if (candidateToContactMap.containsKey(candidateObj.Id)) {
                    candidateObj.Contact__c = candidateToContactMap.get(candidateObj.Id).Id;
                    candidatesToUpdate.add(candidateObj);
                }
            }
            sendWelcomeEmail(candidateList);  
        }catch(Exception exObje){
            ExceptionUtil.log(CandidateTriggerHandler.class.getName(),exObje.getMessage(),CustomConstants.CLASS_MESSAGE);
        }
    }
    
    /**
    * @description :This is a method that check null of contact .
    * @author Priyanka Kumari | 03-12-2025 
    * @param contactsToInsert 
    **/
    public static void nullCheckContact(List<Contact> contactsToInsert){
        if (contactsToInsert.isEmpty()) {
            throw new CustomException(CustomMessageConstants.CONTRACT_IS_EMPTY);
        }
    }
}