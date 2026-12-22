// find all accounts in 'NY'
List<Account> accounts = [
  SELECT Id
  FROM Account
  WHERE BillingState = 'NY'
  WITH USER_MODE
];
// find a specific parent account for all records
Id parentId = [
  SELECT Id
  FROM Account
  WHERE Name = 'ACME Corp'
  WITH USER_MODE
][0]
.Id;
// instantiate a new instance of the Queueable class
UpdateParentAccount updateJob = new UpdateParentAccount(accounts, parentId);
// enqueue the job for processing
ID jobID = System.enqueueJob(updateJob);