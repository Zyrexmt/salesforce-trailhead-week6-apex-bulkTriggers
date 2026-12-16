trigger AddRelatedRecord on Account(after insert, after update) {

    List<Opportunity> oppList = new List<Opportunity>();

    List<Account> toProccess = null;
    switch on Trigger.operationType {
        when AFTER_INSERT {
            toProccess = Trigger.new;
        }
        when AFTER_UPDATE {
            toProccess = [SELECT Id, Name FROM Account WHERE Id IN :Trigger.new AND 
                         Id NOT IN (SELECT AccountId FROM Opportunity WHERE AccountId = :Trigger.new)];
        }
    }


    for( Account a : toProccess) {
         oppList.add(new Opportunity(Name=a.Name + ' Opportunity',
                                       StageName='Prospecting',
                                       CloseDate=System.today().addMonths(1),
                                       AccountId=a.Id));
    }

    if (oppList.size()>0) {
        insert as user oppList;
    }

}

