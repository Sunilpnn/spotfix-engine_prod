import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for CommentResourceApi
void main() {
  final instance = Openapi().getCommentResourceApi();

  group(CommentResourceApi, () {
    //Future<int> countComments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, BuiltList<String> titlePeriodIn, BuiltList<String> titlePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, BuiltList<DateTime> createdDatePeriodIn, BuiltList<DateTime> createdDatePeriodNotIn, DateTime updatedDatePeriodGreaterThan, DateTime updatedDatePeriodLessThan, DateTime updatedDatePeriodGreaterThanOrEqual, DateTime updatedDatePeriodLessThanOrEqual, DateTime updatedDatePeriodEquals, DateTime updatedDatePeriodNotEquals, bool updatedDatePeriodSpecified, BuiltList<DateTime> updatedDatePeriodIn, BuiltList<DateTime> updatedDatePeriodNotIn, bool deletedPeriodEquals, bool deletedPeriodNotEquals, bool deletedPeriodSpecified, BuiltList<bool> deletedPeriodIn, BuiltList<bool> deletedPeriodNotIn, DateTime deletedDatePeriodGreaterThan, DateTime deletedDatePeriodLessThan, DateTime deletedDatePeriodGreaterThanOrEqual, DateTime deletedDatePeriodLessThanOrEqual, DateTime deletedDatePeriodEquals, DateTime deletedDatePeriodNotEquals, bool deletedDatePeriodSpecified, BuiltList<DateTime> deletedDatePeriodIn, BuiltList<DateTime> deletedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, BuiltList<int> ticketIdPeriodIn, BuiltList<int> ticketIdPeriodNotIn, int wardProposalIdPeriodGreaterThan, int wardProposalIdPeriodLessThan, int wardProposalIdPeriodGreaterThanOrEqual, int wardProposalIdPeriodLessThanOrEqual, int wardProposalIdPeriodEquals, int wardProposalIdPeriodNotEquals, bool wardProposalIdPeriodSpecified, BuiltList<int> wardProposalIdPeriodIn, BuiltList<int> wardProposalIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, BuiltList<int> userIdPeriodIn, BuiltList<int> userIdPeriodNotIn, bool distinct }) async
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

    //Future<BuiltList<CommentDTO>> getAllComments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, BuiltList<String> titlePeriodIn, BuiltList<String> titlePeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, BuiltList<DateTime> createdDatePeriodIn, BuiltList<DateTime> createdDatePeriodNotIn, DateTime updatedDatePeriodGreaterThan, DateTime updatedDatePeriodLessThan, DateTime updatedDatePeriodGreaterThanOrEqual, DateTime updatedDatePeriodLessThanOrEqual, DateTime updatedDatePeriodEquals, DateTime updatedDatePeriodNotEquals, bool updatedDatePeriodSpecified, BuiltList<DateTime> updatedDatePeriodIn, BuiltList<DateTime> updatedDatePeriodNotIn, bool deletedPeriodEquals, bool deletedPeriodNotEquals, bool deletedPeriodSpecified, BuiltList<bool> deletedPeriodIn, BuiltList<bool> deletedPeriodNotIn, DateTime deletedDatePeriodGreaterThan, DateTime deletedDatePeriodLessThan, DateTime deletedDatePeriodGreaterThanOrEqual, DateTime deletedDatePeriodLessThanOrEqual, DateTime deletedDatePeriodEquals, DateTime deletedDatePeriodNotEquals, bool deletedDatePeriodSpecified, BuiltList<DateTime> deletedDatePeriodIn, BuiltList<DateTime> deletedDatePeriodNotIn, int ticketIdPeriodGreaterThan, int ticketIdPeriodLessThan, int ticketIdPeriodGreaterThanOrEqual, int ticketIdPeriodLessThanOrEqual, int ticketIdPeriodEquals, int ticketIdPeriodNotEquals, bool ticketIdPeriodSpecified, BuiltList<int> ticketIdPeriodIn, BuiltList<int> ticketIdPeriodNotIn, int wardProposalIdPeriodGreaterThan, int wardProposalIdPeriodLessThan, int wardProposalIdPeriodGreaterThanOrEqual, int wardProposalIdPeriodLessThanOrEqual, int wardProposalIdPeriodEquals, int wardProposalIdPeriodNotEquals, bool wardProposalIdPeriodSpecified, BuiltList<int> wardProposalIdPeriodIn, BuiltList<int> wardProposalIdPeriodNotIn, int userIdPeriodGreaterThan, int userIdPeriodLessThan, int userIdPeriodGreaterThanOrEqual, int userIdPeriodLessThanOrEqual, int userIdPeriodEquals, int userIdPeriodNotEquals, bool userIdPeriodSpecified, BuiltList<int> userIdPeriodIn, BuiltList<int> userIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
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
