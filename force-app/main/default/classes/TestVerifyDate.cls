@isTest
private class TestVerifyDate {
  @isTest
  static void anteriorAoIntervalo() {
    Date result = VerifyDate.CheckDates(
      Date.newInstance(2024, 10, 10),
      Date.newInstance(2024, 10, 8)
    );
    Assert.areEqual(Date.newInstance(2024, 10, 31), result);
  }

  @isTest
  static void dentroDoIntervalo() {
    Date result = VerifyDate.CheckDates(
      Date.newInstance(2024, 10, 10),
      Date.newInstance(2024, 10, 20)
    );
    Assert.areEqual(Date.newInstance(2024, 10, 20), result);
  }

  @isTest
  static void posteriorAoIntervalo() {
    Date result = VerifyDate.CheckDates(
      Date.newInstance(2024, 10, 10),
      Date.newInstance(2024, 12, 20)
    );
    Assert.areEqual(Date.newInstance(2024, 10, 31), result);
  }
}
