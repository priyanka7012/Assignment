trigger BeforeInsert on Account (after insert) {
    Account acc=Trigger.old[0];
    acc.AccountNumber='230942302304850';
    System.debug('hello trigger');
    System.debug(acc.name+acc.AccountNumber);

}