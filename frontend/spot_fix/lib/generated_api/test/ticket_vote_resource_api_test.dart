import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for TicketVoteResourceApi
void main() {
  final instance = Openapi().getTicketVoteResourceApi();

  group(TicketVoteResourceApi, () {
    //Future<int> countTicketVotes({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String voteTypePeriodEquals, String voteTypePeriodNotEquals, bool voteTypePeriodSpecified, BuiltList<String> voteTypePeriodIn, BuiltList<String> voteTypePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, BuiltList<DateTime> createdDatePeriodIn, BuiltList<DateTime> createdDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, BuiltList<int> ticketIdPeriodIn, BuiltList<int> ticketIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, BuiltList<int> userIdPeriodIn, BuiltList<int> userIdPeriodNotIn, bool distinct }) async
    test('test countTicketVotes', () async {
      // TODO
    });

    //Future<TicketVoteDTO> createTicketVote(TicketVoteDTO ticketVoteDTO) async
    test('test createTicketVote', () async {
      // TODO
    });

    //Future deleteTicketVote(int id) async
    test('test deleteTicketVote', () async {
      // TODO
    });

    //Future<BuiltList<TicketVoteDTO>> getAllTicketVotes({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String voteTypePeriodEquals, String voteTypePeriodNotEquals, bool voteTypePeriodSpecified, BuiltList<String> voteTypePeriodIn, BuiltList<String> voteTypePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, BuiltList<DateTime> createdDatePeriodIn, BuiltList<DateTime> createdDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, BuiltList<int> ticketIdPeriodIn, BuiltList<int> ticketIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, BuiltList<int> userIdPeriodIn, BuiltList<int> userIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
    test('test getAllTicketVotes', () async {
      // TODO
    });

    //Future<TicketVoteDTO> getTicketVote(int id) async
    test('test getTicketVote', () async {
      // TODO
    });

    //Future<TicketVoteDTO> partialUpdateTicketVote(int id, TicketVoteDTO ticketVoteDTO) async
    test('test partialUpdateTicketVote', () async {
      // TODO
    });

    //Future<TicketVoteDTO> updateTicketVote(int id, TicketVoteDTO ticketVoteDTO) async
    test('test updateTicketVote', () async {
      // TODO
    });

  });
}
