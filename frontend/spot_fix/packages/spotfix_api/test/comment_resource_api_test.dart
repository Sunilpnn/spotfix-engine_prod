import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for CommentResourceApi
void main() {
  final instance = SpotfixApi().getCommentResourceApi();

  group(CommentResourceApi, () {
    //Future<int> countComments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, List<String> titlePeriodIn, List<String> titlePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, List<DateTime> createdDatePeriodIn, List<DateTime> createdDatePeriodNotIn, DateTime updatedDatePeriodGreaterThan, DateTime updatedDatePeriodLessThan, DateTime updatedDatePeriodGreaterThanOrEqual, DateTime updatedDatePeriodLessThanOrEqual, DateTime updatedDatePeriodEquals, DateTime updatedDatePeriodNotEquals, bool updatedDatePeriodSpecified, List<DateTime> updatedDatePeriodIn, List<DateTime> updatedDatePeriodNotIn, bool deletedPeriodEquals, bool deletedPeriodNotEquals, bool deletedPeriodSpecified, List<bool> deletedPeriodIn, List<bool> deletedPeriodNotIn, DateTime deletedDatePeriodGreaterThan, DateTime deletedDatePeriodLessThan, DateTime deletedDatePeriodGreaterThanOrEqual, DateTime deletedDatePeriodLessThanOrEqual, DateTime deletedDatePeriodEquals, DateTime deletedDatePeriodNotEquals, bool deletedDatePeriodSpecified, List<DateTime> deletedDatePeriodIn, List<DateTime> deletedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, List<int> ticketIdPeriodIn, List<int> ticketIdPeriodNotIn, int wardProposalIdPeriodGreaterThan, int wardProposalIdPeriodLessThan, int wardProposalIdPeriodGreaterThanOrEqual, int wardProposalIdPeriodLessThanOrEqual, int wardProposalIdPeriodEquals, int wardProposalIdPeriodNotEquals, bool wardProposalIdPeriodSpecified, List<int> wardProposalIdPeriodIn, List<int> wardProposalIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, List<int> userIdPeriodIn, List<int> userIdPeriodNotIn, bool distinct }) async
    test('test countComments', () async {
      // TODO
    });

    //Future<CommentDTO> createComment(CommentDTO commentDTO) async
    test('test createComment', () async {
      // TODO
    });

    //Future deleteComment(int id) async
    test('test deleteComment', () async {
      // TODO
    });

    //Future<List<CommentDTO>> getAllComments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, List<String> titlePeriodIn, List<String> titlePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, List<DateTime> createdDatePeriodIn, List<DateTime> createdDatePeriodNotIn, DateTime updatedDatePeriodGreaterThan, DateTime updatedDatePeriodLessThan, DateTime updatedDatePeriodGreaterThanOrEqual, DateTime updatedDatePeriodLessThanOrEqual, DateTime updatedDatePeriodEquals, DateTime updatedDatePeriodNotEquals, bool updatedDatePeriodSpecified, List<DateTime> updatedDatePeriodIn, List<DateTime> updatedDatePeriodNotIn, bool deletedPeriodEquals, bool deletedPeriodNotEquals, bool deletedPeriodSpecified, List<bool> deletedPeriodIn, List<bool> deletedPeriodNotIn, DateTime deletedDatePeriodGreaterThan, DateTime deletedDatePeriodLessThan, DateTime deletedDatePeriodGreaterThanOrEqual, DateTime deletedDatePeriodLessThanOrEqual, DateTime deletedDatePeriodEquals, DateTime deletedDatePeriodNotEquals, bool deletedDatePeriodSpecified, List<DateTime> deletedDatePeriodIn, List<DateTime> deletedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, List<int> ticketIdPeriodIn, List<int> ticketIdPeriodNotIn, int wardProposalIdPeriodGreaterThan, int wardProposalIdPeriodLessThan, int wardProposalIdPeriodGreaterThanOrEqual, int wardProposalIdPeriodLessThanOrEqual, int wardProposalIdPeriodEquals, int wardProposalIdPeriodNotEquals, bool wardProposalIdPeriodSpecified, List<int> wardProposalIdPeriodIn, List<int> wardProposalIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, List<int> userIdPeriodIn, List<int> userIdPeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
    test('test getAllComments', () async {
      // TODO
    });

    //Future<CommentDTO> getComment(int id) async
    test('test getComment', () async {
      // TODO
    });

    //Future<CommentDTO> partialUpdateComment(int id, CommentDTO commentDTO) async
    test('test partialUpdateComment', () async {
      // TODO
    });

    //Future<CommentDTO> updateComment(int id, CommentDTO commentDTO) async
    test('test updateComment', () async {
      // TODO
    });

  });
}
