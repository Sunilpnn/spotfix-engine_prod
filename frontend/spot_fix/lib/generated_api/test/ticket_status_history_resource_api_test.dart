import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for TicketStatusHistoryResourceApi
void main() {
  final instance = Openapi().getTicketStatusHistoryResourceApi();

  group(TicketStatusHistoryResourceApi, () {
    //Future<int> countTicketStatusHistories({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String oldStatusPeriodEquals, String oldStatusPeriodNotEquals, bool oldStatusPeriodSpecified, BuiltList<String> oldStatusPeriodIn, BuiltList<String> oldStatusPeriodNotIn, String newStatusPeriodEquals, String newStatusPeriodNotEquals, bool newStatusPeriodSpecified, BuiltList<String> newStatusPeriodIn, BuiltList<String> newStatusPeriodNotIn, DateTime changedDatePeriodGreaterThan, DateTime changedDatePeriodLessThan, DateTime changedDatePeriodGreaterThanOrEqual, DateTime changedDatePeriodLessThanOrEqual, DateTime changedDatePeriodEquals, DateTime changedDatePeriodNotEquals, bool changedDatePeriodSpecified, BuiltList<DateTime> changedDatePeriodIn, BuiltList<DateTime> changedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, BuiltList<int> ticketIdPeriodIn, BuiltList<int> ticketIdPeriodNotIn, int changedByIdPeriodGreaterThan, int changedByIdPeriodLessThan, int changedByIdPeriodGreaterThanOrEqual, int changedByIdPeriodLessThanOrEqual, int changedByIdPeriodEquals, int changedByIdPeriodNotEquals, bool changedByIdPeriodSpecified, BuiltList<int> changedByIdPeriodIn, BuiltList<int> changedByIdPeriodNotIn, bool distinct }) async
    test('test countTicketStatusHistories', () async {
      // TODO
    });

    //Future<TicketStatusHistoryDTO> createTicketStatusHistory(TicketStatusHistoryDTO ticketStatusHistoryDTO) async
    test('test createTicketStatusHistory', () async {
      // TODO
    });

    //Future deleteTicketStatusHistory(int id) async
    test('test deleteTicketStatusHistory', () async {
      // TODO
    });

    //Future<BuiltList<TicketStatusHistoryDTO>> getAllTicketStatusHistories({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String oldStatusPeriodEquals, String oldStatusPeriodNotEquals, bool oldStatusPeriodSpecified, BuiltList<String> oldStatusPeriodIn, BuiltList<String> oldStatusPeriodNotIn, String newStatusPeriodEquals, String newStatusPeriodNotEquals, bool newStatusPeriodSpecified, BuiltList<String> newStatusPeriodIn, BuiltList<String> newStatusPeriodNotIn, DateTime changedDatePeriodGreaterThan, DateTime changedDatePeriodLessThan, DateTime changedDatePeriodGreaterThanOrEqual, DateTime changedDatePeriodLessThanOrEqual, DateTime changedDatePeriodEquals, DateTime changedDatePeriodNotEquals, bool changedDatePeriodSpecified, BuiltList<DateTime> changedDatePeriodIn, BuiltList<DateTime> changedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, BuiltList<int> ticketIdPeriodIn, BuiltList<int> ticketIdPeriodNotIn, int changedByIdPeriodGreaterThan, int changedByIdPeriodLessThan, int changedByIdPeriodGreaterThanOrEqual, int changedByIdPeriodLessThanOrEqual, int changedByIdPeriodEquals, int changedByIdPeriodNotEquals, bool changedByIdPeriodSpecified, BuiltList<int> changedByIdPeriodIn, BuiltList<int> changedByIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
    test('test getAllTicketStatusHistories', () async {
      // TODO
    });

    //Future<TicketStatusHistoryDTO> getTicketStatusHistory(int id) async
    test('test getTicketStatusHistory', () async {
      // TODO
    });

    //Future<TicketStatusHistoryDTO> partialUpdateTicketStatusHistory(int id, TicketStatusHistoryDTO ticketStatusHistoryDTO) async
    test('test partialUpdateTicketStatusHistory', () async {
      // TODO
    });

    //Future<TicketStatusHistoryDTO> updateTicketStatusHistory(int id, TicketStatusHistoryDTO ticketStatusHistoryDTO) async
    test('test updateTicketStatusHistory', () async {
      // TODO
    });

  });
}
