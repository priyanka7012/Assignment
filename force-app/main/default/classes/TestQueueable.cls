public with sharing class TestQueueable implements Queueable {
    public void execute(QueueableContext bc){
        List<Contact>cc=[SELECT Id ,name from Contact];
    }
  
}