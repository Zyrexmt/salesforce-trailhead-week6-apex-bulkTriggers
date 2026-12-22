public with sharing class LeadProcessor implements Database.Batchable<SObject> {

    public Database.QueryLocator start(Database.BatchableContext context) {
        // TODO: add a WHERE clause to filter records
        return Database.getQueryLocator([SELECT Id FROM Lead]);
    }

    public void execute(Database.BatchableContext context, List<Lead> scope) {
        for (Lead l : scope) {
            l.LeadSource = 'Dreamforce';
        }
        update scope;
    }

    public void finish(Database.BatchableContext context) {

    }
}
