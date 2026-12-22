// Aqui possuimos um código de teste para a classe com método async UpdateParentAccount.
// Neste métodos criamos 1 conta chamada Parent, em seguida criamos 100 contas com nome Test Account e um valor 
// sequencial a frente. Logo após isso temos uma consulta por contas chamadas Parent e retorna o ID
// somente da primeiro registro encotrado. Logo em seguida temos outra consulta que pega todas as contas com nome
// Test Account e qualquer valor na frente (Utilizando o % logo a frente de Account).
// Utilizamos o resultado destas duas consultas como argumento para os parametros do objeto UpdateParentAccount.

// Após isso nós definimos o Test.startTest para deixar claro ao sistema onde começamos a testar o codigo.
// Passamos o System.enqueueJob(updater); para executar o método assíncrono em uma fila de outros
// métodos assíncronos. Com isso fechamos o teste com Test.stopTest.

// A partir dai consultamos o resultado do teste com 
// Assert.areEqual(valor esperado, consulta do que temos no sistema). Que no caso se trada de um 
// Assert.areEqual (O sistema espera ter 100 contas com parentId igual ao da conta primaria, Aqui a consulta
// faz uma contagem de todas as contas que possuem o parentId igual ao parentId usado no método).
// Com isso, caso o sistema retorna o valor esperado, o teste é finalizado com êxito. Caso contrário ele
// retorna erro.


@IsTest
public with sharing class UpdateParentAccountTest {
  @TestSetup
  static void setup() {
    List<Account> accounts = new List<Account>();
    // add a parent account
    accounts.add(new Account(name = 'Parent'));
    // add 100 child accounts
    for (Integer i = 0; i < 100; i++) {
      accounts.add(new Account(name = 'Test Account' + i));
    }
    insert as user accounts;
  }
  @IsTest
  static void testQueueable() {
    // query for test data to pass to queueable class
    Id parentId = [
      SELECT Id
      FROM Account
      WHERE Name = 'Parent'
      WITH USER_MODE
    ][0]
    .Id;
    List<Account> accounts = [
      SELECT Id, Name
      FROM Account
      WHERE Name LIKE 'Test Account%'
      WITH USER_MODE
    ];
    // Create our queueable instance
    UpdateParentAccount updater = new UpdateParentAccount(accounts, parentId);
    // startTest/stopTest block to force async processes to run
    Test.startTest();
    System.enqueueJob(updater);
    Test.stopTest();
    // Validate the job ran. Check if record have correct parentId now
    Assert.areEqual(
      100,
      [SELECT COUNT() FROM Account WHERE parentId = :parentId WITH USER_MODE]
    );
  }
}
