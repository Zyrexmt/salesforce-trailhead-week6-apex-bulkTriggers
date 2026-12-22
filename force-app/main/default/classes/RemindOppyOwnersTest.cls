// Neste exemplo, eu defino o CRON para meia noite do dia 15 de março de 2042, como específiquei o dia do mês,
// não foi necessário informar o dia da semana.

// Depois disso eu crio uma lista vazia chamada opptys que armazenara as oportunidades que já passaram da data
// de fechamento e continuam em aberto. Tammbém crio a variavel Date chamada closeDate que recebe o valor do
// dia de hoje e adiciona -7 dias, ou seja, acaba subtraindo 7 dias a partir do dia atual.

// Depois disso eu monto um for que cria 10 oportunidades com nome Opportunity i (valor atual do for), a variavel
// closeDate como a Data de fechamento da oportunidade e defino o estágio atual da oportunidade como
// Prospecção (Prospecting). Ainda no for, eu adiciono a oportunidade criada à lista opptys. Com isso finalizo 
// meu loop atual.

// Depois que o for é completado, o código realiza um insert a partir da lista opptys. Inserindo no banco de dados
// todo os objetos presentes na lista.

// Em seguida eu crio um Map chamado opptyMap que mapeia oportunidades a partir de seu Id, este Map recebe como
// conteudo toda a lista opptys. Abaixo eu crio uma Lista de Id chamada opptyIds que recebe todas chaves
// do Map opptyMap (keySet()).

// Com isso eu inicio o teste com Test.StartTest. Logo abaixo eu crio uma String chamada jobId para armazenar
// o Id do método assíncrono agendado que eu estou executando. Como valor para essa variavel eu executo um
// método agendado com o nome do Agendamento (ScheduledApexTest), a expressão Cron (momento em que deve ser
// executado o método) e o método agendado que deve ser executado (RemingOpptyOwners).

// Logo abaixo ele cria uma Lista de tarefas chamada lt que recebe todas as tarefas que possuem o id atribuido
// igual ao Id de qualquer uma dads oportunidades da lista opptyIds. E realize um Assert para confirmar
// se o método ainda não foi executado. Por isso o esperado é 0 quando comparado ao tamanho da lista recebida e
// informa a mensagem "Tarefas existem antes de o trabalho ser executado (Tasks exit before job has run)".

// A partir disso ele finaliza o teste com Test.stopTest(). e novamente utiliza a lista lt criada anteriormente
// com a mesma query soql para consultar todas as tarefas em que o id de oportunidade atribuido seja igual a
// algum id presente na lista de Id opptyIds. Com isso o sistema realiza uma verificação com o Assert.
// Como parametro para o Assert. O experado é o tamanho (size) da lista opptyIds e o valor atual é o tamanho (size)
// da lista lt, a mensagem de erro deste Assert é "As tarefas não foram criadas (Tasks were not created)".

// Em seguida é criado uma lista de CronTrigger chamada ct que consulta o agendamento que acabei de criar 
// a partir do jobId que retorna quando o agendamento vai ser executado novamente. Posteriormente é realizado
// um System.debug para ser apresentado no console a próxima data de execução.

@IsTest
private with sharing class RemindOppyOwnersTest {
  // Placeholder CRON expression: midnight on March 15.
  // Because this is a test, job executes
  // immediately after Test.stopTest(), not at the time set in the CRON expression
  public static String CRON_EXP = '0 0 0 15 3 ? 2042';

  @IsTest
  static void testScheduledJob() {
    // Create some out-of-date Opportunity records
    List<Opportunity> opptys = new List<Opportunity>();
    Date closeDate = Date.today().addDays(-7);
    for (Integer i = 0; i < 10; i++) {
      Opportunity o = new Opportunity(
        Name = 'Opportunity ' + i,
        CloseDate = closeDate,
        StageName = 'Prospecting'
      );
      opptys.add(o);
    }
    insert as user opptys;

    // Get the IDs of the opportunities we just inserted
    Map<Id, Opportunity> opptyMap = new Map<Id, Opportunity>(opptys);
    List<Id> opptyIds = new List<Id>(opptyMap.keySet());
    Test.startTest();
    // Schedule the test job
    String jobId = System.schedule(
      'ScheduledApexTest',
      CRON_EXP,
      new RemindOpptyOwners()
    );

    // Verify the scheduled job has not run yet.
    List<Task> lt = [
      SELECT Id
      FROM Task
      WHERE WhatId IN :opptyIds
      WITH USER_MODE
    ];
    Assert.areEqual(0, lt.size(), 'Tasks exist before job has run');
    // Stopping the test will run the job synchronously
    Test.stopTest();
    // Now that the scheduled job has executed,
    // check that our tasks were created
    lt = [
      SELECT Id
      FROM Task
      WHERE WhatId IN :opptyIds
      WITH USER_MODE
    ];
    Assert.areEqual(opptyIds.size(), lt.size(), 'Tasks were not created');

    // Check the scheduled time
    List<CronTrigger> ct = [
      SELECT Id, TimesTriggered, NextFireTime
      FROM CronTrigger
      WHERE Id = :jobId
      WITH USER_MODE
    ];
    System.debug('Next Fire Time ' + ct[0].NextFireTime);
  }
}