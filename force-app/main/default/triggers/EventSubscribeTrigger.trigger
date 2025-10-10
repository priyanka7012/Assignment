trigger EventSubscribeTrigger on publish_contact__e (after insert) {
    new EventSubscribeTriggerHandler().execute();
}