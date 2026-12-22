public with sharing class AddPrimaryContact implements Queueable {

    private Contact contact;
        private String state;

    public AddPrimaryContact(Contact contact1, String state1) {
        this.contact = contact1;
        this.state = state1;
    }

    public void execute(QueueableContext context) {
        List<Account> accounts = [SELECT Id FROM Account WHERE BillingState = :state LIMIT 200];

        List<Contact> contacts = new List<Contact>();
        for (Account acc: accounts) {
            Contact copia = contact.clone();
            copia.AccountId = acc.Id;
            contacts.add(copia);
        }

        insert as user contacts;

    }

}
