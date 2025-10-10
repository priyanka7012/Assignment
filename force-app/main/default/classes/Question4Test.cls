@isTest
public class Question4Test {
    @isTest
     public static void funTest()
    {
        List<Task>taskList=Question4.fun();
        for(Task t:taskList)
        {
            
           System.assertEquals('Completed', t.Status, 'Task should be marked as completed');
        }
    }

}