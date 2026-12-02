import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for TicketVoteResourceApi
void main() {
  final instance = SpotfixApi().getTicketVoteResourceApi();

  group(TicketVoteResourceApi, () {
    //Future<int> countTicketVotes({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String voteTypePeriodEquals, String voteTypePeriodNotEquals, bool voteTypePeriodSpecified, List<String> voteTypePeriodIn, List<String> voteTypePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, List<DateTime> createdDatePeriodIn, List<DateTime> createdDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, List<int> ticketIdPeriodIn, List<int> ticketIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, List<int> userIdPeriodIn, List<int> userIdPeriodNotIn, bool distinct }) async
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

    //Future<List<TicketVoteDTO>> getAllTicketVotes({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String voteTypePeriodEquals, String voteTypePeriodNotEquals, bool voteTypePeriodSpecified, List<String> voteTypePeriodIn, List<String> voteTypePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, List<DateTime> createdDatePeriodIn, List<DateTime> createdDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, List<int> ticketIdPeriodIn, List<int> ticketIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, List<int> userIdPeriodIn, List<int> userIdPeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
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
