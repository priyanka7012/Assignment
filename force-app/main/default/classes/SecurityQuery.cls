public class SecurityQuery {
  public static void fun()
   {
     Map<Id, Account> accMap = new Map<Id, Account>([SELECT Id, Name FROM Account LIMIT 10]);
     for(Id accId:accMap.keySet()){
         System.debug(accMap.get(accId).Name);
     }

   }
  public static void fun1()
  {
      List<Account> accList = [SELECT Name FROM Account WITH SECURITY_ENFORCED LIMIT 10];
      for(Account a:accList){
          System.debug(a.Name);
      }

  }
    public static void fun2()
    {
         List<Account> accounts = [SELECT Id,Name FROM Account WHERE Name = 'Test Ck'];
         System.debug(accounts);
        if (!accounts.isEmpty()) {
            Set<Id> accountIds = new Set<Id>();
            for (Account acc : accounts) {
                accountIds.add(acc.Id);
            }
           List<Contact> contactsToUpdate = [SELECT Id, FirstName, LastName FROM Contact WHERE AccountId IN :accountIds];
            System.debug(contactsToUpdate);
             for (Contact con : contactsToUpdate) {
                con.FirstName = 'updated'; 
            }
            for(Contact c:contactsToUpdate)
             System.debug(c.FirstName);
            update contactsToUpdate;
    }
}
}