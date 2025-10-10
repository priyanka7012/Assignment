/**
 * @description       : This Queueable class is used to generate Resume for the  multiple Candidate and called from GenerateResume Contoller
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
public class GenerateResumeQueueable implements Queueable,Database.AllowsCallouts {
    private static final String ID='id';
    private static final String TEST_MESSAGE='TEST';
    private static final String RESUME_PDF='_Resume.pdf';
    private static final String APPLICATION_PDF='application/pdf';
    private List<Id> candidateIds;
    /**
    * @description :This contructor initialize the candidateIds.
    * @author Priyanka Kumari | 12-15-2024 
    * @param candidateIds 
    **/
    public GenerateResumeQueueable(List<Id> candidateIds) {
        this.candidateIds = candidateIds;
    }
    /**
    * @description :The excute method is used to call the Queueable class and send the resume to the Candidate.
    * @author Priyanka Kumari | 12-10-2024 
    * @param context 
    **/
    public void execute(QueueableContext context) {
        List<Attachment> attachmentsToInsert = new List<Attachment>();
        List<Candidate__c> candidatesList = [SELECT Id, 
                                                     First_Name__c
                                                FROM Candidate__c
                                                WHERE Id IN :candidateIds];
        try{
            if(candidatesList.isEmpty() || candidatesList.size()==0){
                throw new CustomException(CustomMessageConstants.CANDIDATE_EMPTY);
            }
            for (Candidate__c candidateId : candidatesList) {
                    PageReference vfPage = Page.GenerateResume;
                    vfPage.getParameters().put(ID, candidateId.Id);
                    Blob pdfBlob;
                    if(!Test.isRunningTest()){
                         pdfBlob = vfPage.getContentAsPDF();
                    }
                    else {
                        pdfBlob =Blob.valueOf(TEST_MESSAGE);
                    }
                    Attachment attachment = new Attachment(
                    ParentId = candidateId.Id,
                    Name = candidateId.First_Name__c + RESUME_PDF,
                    Body = pdfBlob,
                    ContentType = APPLICATION_PDF);
                    attachmentsToInsert.add(attachment);
                }
            insert AS User attachmentsToInsert;
        }catch(Exception exObje){
            ExceptionUtil.log(GenerateResumeQueueable.class.getName(),exObje.getMessage(),CustomConstants.CLASS_MESSAGE);
        }  
    }
}