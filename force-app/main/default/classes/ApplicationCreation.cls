public class ApplicationCreation {
  public void fun()
  {
     sObject ac=[select Name ,Phone from Account limit 1];
      Account acc=  (Account) ac;
      System.debug(acc.Name + acc.Phone);
      
  }
}