/**
 * @description       : Handler for processing Position record updates.
 * @author            : Priyanka Kumari
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
 **/
public with sharing class PositionTriggerHandler extends ExtendedTriggerHandler {
    private static final String JOB_DESCRIPTION ='Job Description';
    private static final  String REQUIRED_SKILLS ='Required Skills';
    private static final  String HIRING_MANAGER ='Hiring Manager';
    private static final String POSITION_CHANGE_EMAIL='Position_Change_Email';
    private static final String POSITION_JOB_NAME='{!Positionjob__c.Name}';
    private static final String POSITION_NAME='{!Position__c.Name}';

    /**
     * @description       : Processes updates to Position records and publishes events.
     * @author            : Priyanka Kumari
     * @param newPositionsList : List of updated Position records (Trigger.new)
     * @param idVsoldPositionsMap : Map of old Position records (Trigger.oldMap)
     **/
    public static void positionUpdate(List<Position__c> newPositionsList,
                                      Map<Id, Position__c> idVsoldPositionsMap) {
        List<JobPostingUpdates_Event__e> eventsToPublishList = new List<JobPostingUpdates_Event__e>();
        List<Id>positionIdList=new List<Id>();
        try{
            for (Position__c positionObj : newPositionsList) {
                Position__c oldPositionObj = idVsoldPositionsMap.get(positionObj.Id);
                List<String> updatedFieldsList = new List<String>();
                if(positionObj.Job_Description__c != oldPositionObj.Job_Description__c) {
                    updatedFieldsList.add(JOB_DESCRIPTION);
                }
                if(positionObj.Skill_Required__c != oldPositionObj.Skill_Required__c) {
                    updatedFieldsList.add(REQUIRED_SKILLS);
                }
                if (positionObj.Hiring_Manager__c != oldPositionObj.Hiring_Manager__c) {
                    updatedFieldsList.add(HIRING_MANAGER);  
                }
                if (updatedFieldsList.isEmpty()) {
                    throw new CustomException(CustomMessageConstants.UPDATED_LIST_EMPTY);
                }
                JobPostingUpdates_Event__e jobEventObj = new JobPostingUpdates_Event__e(
                    PositionId__c = positionObj.Id,
                    updatedF__c = String.join(updatedFieldsList, ', '), 
                    UpdatedBy__c = UserInfo.getUserId(),        
                    Time__c = System.now()                        
                );
                PositionIdList.add(positionObj.Id);
                eventsToPublishList.add(jobEventObj);  
            }
            sendEmailToCandidate(positionIdList, eventsToPublishList);
            publishAllPositionEvent(eventsToPublishList);

        }catch(Exception exObje){
            ExceptionUtil.log(PositionTriggerHandler.class.getName(),exObje.getMessage(),
                              CustomConstants.CLASS_MESSAGE);
        }
    }
    /**
    * @description :This method is used to publish JobPostingUpdates_Event__e event.
    * @author Priyanka Kumari | 12-15-2024 
    * @param eventsToPublishList 
    **/
    public static void publishAllPositionEvent(List<JobPostingUpdates_Event__e> eventsToPublishList ){
        try {
            if (eventsToPublishList.isEmpty()) {
                throw new CustomException(CustomMessageConstants.EVENT_NOT_PUBLISH);
            } 
            EventBus.publish(eventsToPublishList);
        }catch (Exception exObje) {
            ExceptionUtil.log(PositionTriggerHandler.class.getName(),exObje.getMessage(),
                              CustomConstants.CLASS_MESSAGE);
        }
    }
    /**
    * @description :This method notify the candidate about position changes.
    * @author Priyanka Kumari | 12-21-2024 
    * @param positionIdList 
    * @param eventsToPublishList 
    **/
    public static void sendEmailToCandidate(List<Id> positionIdList,List<JobPostingUpdates_Event__e> eventsToPublishList){
        List<Messaging.SingleEmailMessage> emailList=new List<Messaging.SingleEmailMessage>();
        try{
            List<EmailTemplate>emailTemplateList=[SELECT id,
                                                          name ,
                                                          DeveloperName,
                                                          HtmlValue         
                                                    FROM EmailTemplate 
                                                    WHERE DeveloperName=:POSITION_CHANGE_EMAIL
                                                    WITH SECURITY_ENFORCED LIMIT 1];

            List<Job_Application__c>jobApplicationList=[SELECT Id,
                                                               Candidate__c,
                                                               Candidate__r.Email__c,
                                                               Position__c,
                                                               Position__r.id,
                                                               Position__r.Name,
                                                               Candidate__r.Contact__r.id,
                                                               Position__r.Job_Description__c
                                                        FROM Job_Application__c
                                                        WHERE Position__c IN:positionIdList
                                                        WITH SECURITY_ENFORCED];
            String modifiedHtmlValue = emailTemplateList[0].HtmlValue;
            if(!jobApplicationList.isEmpty() && eventsToPublishList.size()>0 && 
                    emailTemplateList.size()>0){ 
                modifiedHtmlValue=modifiedHtmlValue.replace(POSITION_JOB_NAME,
                                                            eventsToPublishList[0]. updatedF__c+' ');
              
                for(Job_Application__c jobApplication:jobApplicationList){
                    modifiedHtmlValue=modifiedHtmlValue.replace(POSITION_NAME, 
                                                                jobApplication.Position__r.Name);                      
                    Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                    email.setToAddresses(new String[] {jobApplication.Candidate__r.Email__c});
                    email.setTargetObjectId(jobApplication.Candidate__r.Contact__r.id);
                    email.setWhatId(jobApplication.Candidate__r.id);
                    email.setTemplateId(emailTemplateList[0].id);
                    email.setHtmlBody(modifiedHtmlValue);
                    emailList.add(email);
                }
            }
            if(emailList.size()==0){
                throw new CustomException(CustomMessageConstants.MESSAGE_NOT_SEND);
            }
            Messaging.sendEmail(emailList);
        }catch(Exception exObje){
            ExceptionUtil.log(PositionTriggerHandler.class.getName(),exObje.getMessage(),CustomConstants.CLASS_MESSAGE);
        }
    }
    /**
    * @description :The method override s the TriggerHandler's afterUpdate method.
    * @author Priyanka Kumari | 12-15-2024 
    **/
    public override void afterUpdate() {
        positionUpdate(Trigger.new, (Map<Id, Position__c>)Trigger.oldMap);
    }
}