import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for ProxyDelegationResourceApi
void main() {
  final instance = Openapi().getProxyDelegationResourceApi();

  group(ProxyDelegationResourceApi, () {
    //Future<int> countProxyDelegations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String scopePeriodEquals, String scopePeriodNotEquals, bool scopePeriodSpecified, BuiltList<String> scopePeriodIn, BuiltList<String> scopePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, BuiltList<String> categoryPeriodIn, BuiltList<String> categoryPeriodNotIn, DateTime delegatedDatePeriodGreaterThan, DateTime delegatedDatePeriodLessThan, DateTime delegatedDatePeriodGreaterThanOrEqual, DateTime delegatedDatePeriodLessThanOrEqual, DateTime delegatedDatePeriodEquals, DateTime delegatedDatePeriodNotEquals, bool delegatedDatePeriodSpecified, BuiltList<DateTime> delegatedDatePeriodIn, BuiltList<DateTime> delegatedDatePeriodNotIn, DateTime expiryDatePeriodGreaterThan, DateTime expiryDatePeriodLessThan, DateTime expiryDatePeriodGreaterThanOrEqual, DateTime expiryDatePeriodLessThanOrEqual, DateTime expiryDatePeriodEquals, DateTime expiryDatePeriodNotEquals, bool expiryDatePeriodSpecified, BuiltList<DateTime> expiryDatePeriodIn, BuiltList<DateTime> expiryDatePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, BuiltList<bool> activePeriodIn, BuiltList<bool> activePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, BuiltList<int> wardIdPeriodIn, BuiltList<int> wardIdPeriodNotIn, int delegatorIdPeriodGreaterThan, int delegatorIdPeriodLessThan, int delegatorIdPeriodGreaterThanOrEqual, int delegatorIdPeriodLessThanOrEqual, int delegatorIdPeriodEquals, int delegatorIdPeriodNotEquals, bool delegatorIdPeriodSpecified, BuiltList<int> delegatorIdPeriodIn, BuiltList<int> delegatorIdPeriodNotIn, int delegateeIdPeriodGreaterThan, int delegateeIdPeriodLessThan, int delegateeIdPeriodGreaterThanOrEqual, int delegateeIdPeriodLessThanOrEqual, int delegateeIdPeriodEquals, int delegateeIdPeriodNotEquals, bool delegateeIdPeriodSpecified, BuiltList<int> delegateeIdPeriodIn, BuiltList<int> delegateeIdPeriodNotIn, bool distinct }) async
    test('test countProxyDelegations', () async {
      // TODO
    });

    //Future<ProxyDelegationDTO> createProxyDelegation(ProxyDelegationDTO proxyDelegationDTO) async
    test('test createProxyDelegation', () async {
      // TODO
    });

    //Future deleteProxyDelegation(int id) async
    test('test deleteProxyDelegation', () async {
      // TODO
    });

    //Future<BuiltList<ProxyDelegationDTO>> getAllProxyDelegations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String scopePeriodEquals, String scopePeriodNotEquals, bool scopePeriodSpecified, BuiltList<String> scopePeriodIn, BuiltList<String> scopePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, BuiltList<String> categoryPeriodIn, BuiltList<String> categoryPeriodNotIn, DateTime delegatedDatePeriodGreaterThan, DateTime delegatedDatePeriodLessThan, DateTime delegatedDatePeriodGreaterThanOrEqual, DateTime delegatedDatePeriodLessThanOrEqual, DateTime delegatedDatePeriodEquals, DateTime delegatedDatePeriodNotEquals, bool delegatedDatePeriodSpecified, BuiltList<DateTime> delegatedDatePeriodIn, BuiltList<DateTime> delegatedDatePeriodNotIn, DateTime expiryDatePeriodGreaterThan, DateTime expiryDatePeriodLessThan, DateTime expiryDatePeriodGreaterThanOrEqual, DateTime expiryDatePeriodLessThanOrEqual, DateTime expiryDatePeriodEquals, DateTime expiryDatePeriodNotEquals, bool expiryDatePeriodSpecified, BuiltList<DateTime> expiryDatePeriodIn, BuiltList<DateTime> expiryDatePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, BuiltList<bool> activePeriodIn, BuiltList<bool> activePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, BuiltList<int> wardIdPeriodIn, BuiltList<int> wardIdPeriodNotIn, int delegatorIdPeriodGreaterThan, int delegatorIdPeriodLessThan, int delegatorIdPeriodGreaterThanOrEqual, int delegatorIdPeriodLessThanOrEqual, int delegatorIdPeriodEquals, int delegatorIdPeriodNotEquals, bool delegatorIdPeriodSpecified, BuiltList<int> delegatorIdPeriodIn, BuiltList<int> delegatorIdPeriodNotIn, int delegateeIdPeriodGreaterThan, int delegateeIdPeriodLessThan, int delegateeIdPeriodGreaterThanOrEqual, int delegateeIdPeriodLessThanOrEqual, int delegateeIdPeriodEquals, int delegateeIdPeriodNotEquals, bool delegateeIdPeriodSpecified, BuiltList<int> delegateeIdPeriodIn, BuiltList<int> delegateeIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
    test('test getAllProxyDelegations', () async {
      // TODO
    });

    //Future<ProxyDelegationDTO> getProxyDelegation(int id) async
    test('test getProxyDelegation', () async {
      // TODO
    });

    //Future<ProxyDelegationDTO> partialUpdateProxyDelegation(int id, ProxyDelegationDTO proxyDelegationDTO) async
    test('test partialUpdateProxyDelegation', () async {
      // TODO
    });

    //Future<ProxyDelegationDTO> updateProxyDelegation(int id, ProxyDelegationDTO proxyDelegationDTO) async
    test('test updateProxyDelegation', () async {
      // TODO
    });

  });
}
