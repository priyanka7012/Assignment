trigger MyFirstAfterInsertTigger on Contact ( after insert) {
	MyFirstTiggerHandler.upsertContact(Trigger.new);
}