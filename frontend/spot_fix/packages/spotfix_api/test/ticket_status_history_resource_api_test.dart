import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for TicketStatusHistoryResourceApi
void main() {
  final instance = SpotfixApi().getTicketStatusHistoryResourceApi();

  group(TicketStatusHistoryResourceApi, () {
    //Future<int> countTicketStatusHistories({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String oldStatusPeriodEquals, String oldStatusPeriodNotEquals, bool oldStatusPeriodSpecified, List<String> oldStatusPeriodIn, List<String> oldStatusPeriodNotIn, String newStatusPeriodEquals, String newStatusPeriodNotEquals, bool newStatusPeriodSpecified, List<String> newStatusPeriodIn, List<String> newStatusPeriodNotIn, DateTime changedDatePeriodGreaterThan, DateTime changedDatePeriodLessThan, DateTime changedDatePeriodGreaterThanOrEqual, DateTime changedDatePeriodLessThanOrEqual, DateTime changedDatePeriodEquals, DateTime changedDatePeriodNotEquals, bool changedDatePeriodSpecified, List<DateTime> changedDatePeriodIn, List<DateTime> changedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, List<int> ticketIdPeriodIn, List<int> ticketIdPeriodNotIn, int changedByIdPeriodGreaterThan, int changedByIdPeriodLessThan, int changedByIdPeriodGreaterThanOrEqual, int changedByIdPeriodLessThanOrEqual, int changedByIdPeriodEquals, int changedByIdPeriodNotEquals, bool changedByIdPeriodSpecified, List<int> changedByIdPeriodIn, List<int> changedByIdPeriodNotIn, bool distinct }) async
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

    //Future<List<TicketStatusHistoryDTO>> getAllTicketStatusHistories({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String oldStatusPeriodEquals, String oldStatusPeriodNotEquals, bool oldStatusPeriodSpecified, List<String> oldStatusPeriodIn, List<String> oldStatusPeriodNotIn, String newStatusPeriodEquals, String newStatusPeriodNotEquals, bool newStatusPeriodSpecified, List<String> newStatusPeriodIn, List<String> newStatusPeriodNotIn, DateTime changedDatePeriodGreaterThan, DateTime changedDatePeriodLessThan, DateTime changedDatePeriodGreaterThanOrEqual, DateTime changedDatePeriodLessThanOrEqual, DateTime changedDatePeriodEquals, DateTime changedDatePeriodNotEquals, bool changedDatePeriodSpecified, List<DateTime> changedDatePeriodIn, List<DateTime> changedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, List<int> ticketIdPeriodIn, List<int> ticketIdPeriodNotIn, int changedByIdPeriodGreaterThan, int changedByIdPeriodLessThan, int changedByIdPeriodGreaterThanOrEqual, int changedByIdPeriodLessThanOrEqual, int changedByIdPeriodEquals, int changedByIdPeriodNotEquals, bool changedByIdPeriodSpecified, List<int> changedByIdPeriodIn, List<int> changedByIdPeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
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
