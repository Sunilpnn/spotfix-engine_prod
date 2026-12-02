import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for ProxyDelegationResourceApi
void main() {
  final instance = SpotfixApi().getProxyDelegationResourceApi();

  group(ProxyDelegationResourceApi, () {
    //Future<int> countProxyDelegations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String scopePeriodEquals, String scopePeriodNotEquals, bool scopePeriodSpecified, List<String> scopePeriodIn, List<String> scopePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, List<String> categoryPeriodIn, List<String> categoryPeriodNotIn, DateTime delegatedDatePeriodGreaterThan, DateTime delegatedDatePeriodLessThan, DateTime delegatedDatePeriodGreaterThanOrEqual, DateTime delegatedDatePeriodLessThanOrEqual, DateTime delegatedDatePeriodEquals, DateTime delegatedDatePeriodNotEquals, bool delegatedDatePeriodSpecified, List<DateTime> delegatedDatePeriodIn, List<DateTime> delegatedDatePeriodNotIn, DateTime expiryDatePeriodGreaterThan, DateTime expiryDatePeriodLessThan, DateTime expiryDatePeriodGreaterThanOrEqual, DateTime expiryDatePeriodLessThanOrEqual, DateTime expiryDatePeriodEquals, DateTime expiryDatePeriodNotEquals, bool expiryDatePeriodSpecified, List<DateTime> expiryDatePeriodIn, List<DateTime> expiryDatePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, List<bool> activePeriodIn, List<bool> activePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, List<int> wardIdPeriodIn, List<int> wardIdPeriodNotIn, int delegatorIdPeriodGreaterThan, int delegatorIdPeriodLessThan, int delegatorIdPeriodGreaterThanOrEqual, int delegatorIdPeriodLessThanOrEqual, int delegatorIdPeriodEquals, int delegatorIdPeriodNotEquals, bool delegatorIdPeriodSpecified, List<int> delegatorIdPeriodIn, List<int> delegatorIdPeriodNotIn, int delegateeIdPeriodGreaterThan, int delegateeIdPeriodLessThan, int delegateeIdPeriodGreaterThanOrEqual, int delegateeIdPeriodLessThanOrEqual, int delegateeIdPeriodEquals, int delegateeIdPeriodNotEquals, bool delegateeIdPeriodSpecified, List<int> delegateeIdPeriodIn, List<int> delegateeIdPeriodNotIn, bool distinct }) async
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

    //Future<List<ProxyDelegationDTO>> getAllProxyDelegations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String scopePeriodEquals, String scopePeriodNotEquals, bool scopePeriodSpecified, List<String> scopePeriodIn, List<String> scopePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, List<String> categoryPeriodIn, List<String> categoryPeriodNotIn, DateTime delegatedDatePeriodGreaterThan, DateTime delegatedDatePeriodLessThan, DateTime delegatedDatePeriodGreaterThanOrEqual, DateTime delegatedDatePeriodLessThanOrEqual, DateTime delegatedDatePeriodEquals, DateTime delegatedDatePeriodNotEquals, bool delegatedDatePeriodSpecified, List<DateTime> delegatedDatePeriodIn, List<DateTime> delegatedDatePeriodNotIn, DateTime expiryDatePeriodGreaterThan, DateTime expiryDatePeriodLessThan, DateTime expiryDatePeriodGreaterThanOrEqual, DateTime expiryDatePeriodLessThanOrEqual, DateTime expiryDatePeriodEquals, DateTime expiryDatePeriodNotEquals, bool expiryDatePeriodSpecified, List<DateTime> expiryDatePeriodIn, List<DateTime> expiryDatePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, List<bool> activePeriodIn, List<bool> activePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, List<int> wardIdPeriodIn, List<int> wardIdPeriodNotIn, int delegatorIdPeriodGreaterThan, int delegatorIdPeriodLessThan, int delegatorIdPeriodGreaterThanOrEqual, int delegatorIdPeriodLessThanOrEqual, int delegatorIdPeriodEquals, int delegatorIdPeriodNotEquals, bool delegatorIdPeriodSpecified, List<int> delegatorIdPeriodIn, List<int> delegatorIdPeriodNotIn, int delegateeIdPeriodGreaterThan, int delegateeIdPeriodLessThan, int delegateeIdPeriodGreaterThanOrEqual, int delegateeIdPeriodLessThanOrEqual, int delegateeIdPeriodEquals, int delegateeIdPeriodNotEquals, bool delegateeIdPeriodSpecified, List<int> delegateeIdPeriodIn, List<int> delegateeIdPeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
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
