// Aqui temos a chamada do metodo agendado que realiza a verificação de oportunidade que excederam a data de 
// fechamento. A partir desta chamada definimos o CRON (instância de tempo 
// (Segundo | Minuto | Hora | Dia | Mês | Dia da semana | Ano)) para informar quando deve ser executado o código
// Lembrando que você informa o Dia OU o Dia da semana, ou seja, se informar um, não é necessário informar o outro.

RemindOpptyOwners reminder = new RemindOpptyOwners();
// Seconds Minutes Hours Day_of_month Month Day_of_week optional_year
String sch = '20 30 8 10 2 ?';
String jobID = System.schedule('Remind Opp Owners', sch, reminder);