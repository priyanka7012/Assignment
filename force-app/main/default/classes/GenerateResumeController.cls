/**
 * @description       : This a contoller that called from Resume button from candidate object and 
 *                      Take multiple candidate id to generate resume
 * @author            : Priyanka Kumari
 * @group             : 
 * @last modified on  : 03-19-2025
 * @last modified by  : Priyanka Kumari
**/
global with sharing class GenerateResumeController {
    private static final String ERROR = 'Exception';
    private static final String OK='Ok';
    /**
     * @description 
     * @author Priyanka Kumari | 12-13-2024 
     * @param candidateIdList 
     **/
    public class RecordWrapper {
       public String candidateId;
    }
    /**
    * @description :The method is used to call the generateResume method from GenerateResumeController class
    * @author Priyanka Kumari | 12-15-2024 
    * @param candidateId 
    * @return String 
    **/
     webservice static String callGenerateResume(String candidateId) {
        try {
            if(String.isBlank(candidateId)){
               throw new CustomException(CustomMessageConstants.CANDIDATE_EMPTY);
            }
            List<RecordWrapper> recordList =(List<RecordWrapper>)JSON.deserialize(candidateId,   
                                                                                  List<RecordWrapper>.class);
            List<String> candidateIdList = new List<String>();
            for (RecordWrapper record : recordList) {
                candidateIdList.add(record.candidateId);
            }
            GenerateResumeQueueable generateResumeInst = new GenerateResumeQueueable(candidateIdList);
            System.enqueueJob(generateResumeInst);
            return OK;
        } catch (Exception exObje) {
            ExceptionUtil.log(GenerateResumeController.class.getName(),exObje.getMessage(),CustomConstants.CLASS_MESSAGE);
            return ERROR + exObje.getMessage();
        }
    }
}