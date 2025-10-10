public class QueryListAccount {
 public static void fun()
 {
     Map<Id, Account> accMap = new Map<Id, Account>([SELECT Id, Name FROM Account LIMIT 10]);
    for(Id accountId:accMap.keySet())
    {
        Account a=accMap.get(accountId);
        System.debug(a.Name);
    }
 }
}