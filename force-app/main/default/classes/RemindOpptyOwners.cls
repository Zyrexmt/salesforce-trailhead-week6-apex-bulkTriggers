// Neste código eu começo realizando uma consulta que retorna o Id, nome, proprietário e data de fechammento
// de cada oportunidade que a data de fechamento foi excedida e não estpa fechada.

// Após pegar esta lista de oportunidades que atendem a este critério, ele cria uma lista de tarefas vazia para
// armazenar as futuras tarefas referentes a cada item da lista anterior.

// Com isso ele cria um for que percorre a lista de Objetos opptys e para cada oportunidade dentro dessa lista
// ele cria um tarefa, com o assunto "Atualize a oportunidade", prioridade "normal", status "não inciciado"
// atribui a tarefa ao id da oportunidade atual do loop. Depois de criar a tarefa ele adiciona ela na lista
// vazia criada acima do loop for.

// Depois que o for iterar toda a lista opptys e adicionar a lista newTask cada uma das tarefas criadas. Ele
// realiza um insert na lista de tarefas criadas. Assim adicionando todas as tarefas de uma vez só no banco 
// de dados.

public with sharing class RemindOpptyOwners implements Schedulable {
  public void execute(SchedulableContext ctx) {
    List<Opportunity> opptys = [
      SELECT Id, Name, OwnerId, CloseDate
      FROM Opportunity
      WHERE IsClosed = FALSE AND CloseDate < TODAY
      WITH USER_MODE
    ];
    // Create a task for each opportunity in the list
    List<Task> tasks = new List<Task>();
    for (Opportunity opp : opptys) {
      Task newTask = new Task(
        Subject = 'Update the Opportunity!',
        Priority = 'Normal',
        Status = 'Not Started',
        WhatId = opp.Id
      );
      tasks.add(newTask);
    }
    insert as user tasks;
  }
}