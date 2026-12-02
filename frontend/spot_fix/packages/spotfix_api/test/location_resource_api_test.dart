import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for LocationResourceApi
void main() {
  final instance = SpotfixApi().getLocationResourceApi();

  group(LocationResourceApi, () {
    //Future<int> countLocations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String addressTextPeriodContains, String addressTextPeriodDoesNotContain, String addressTextPeriodEquals, String addressTextPeriodNotEquals, bool addressTextPeriodSpecified, List<String> addressTextPeriodIn, List<String> addressTextPeriodNotIn, String landmarkPeriodContains, String landmarkPeriodDoesNotContain, String landmarkPeriodEquals, String landmarkPeriodNotEquals, bool landmarkPeriodSpecified, List<String> landmarkPeriodIn, List<String> landmarkPeriodNotIn, double latitudePeriodGreaterThan, double latitudePeriodLessThan, double latitudePeriodGreaterThanOrEqual, double latitudePeriodLessThanOrEqual, double latitudePeriodEquals, double latitudePeriodNotEquals, bool latitudePeriodSpecified, List<double> latitudePeriodIn, List<double> latitudePeriodNotIn, double longitudePeriodGreaterThan, double longitudePeriodLessThan, double longitudePeriodGreaterThanOrEqual, double longitudePeriodLessThanOrEqual, double longitudePeriodEquals, double longitudePeriodNotEquals, bool longitudePeriodSpecified, List<double> longitudePeriodIn, List<double> longitudePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, List<int> wardIdPeriodIn, List<int> wardIdPeriodNotIn, bool distinct }) async
    test('test countLocations', () async {
      // TODO
    });

    //Future<LocationDTO> createLocation(LocationDTO locationDTO) async
    test('test createLocation', () async {
      // TODO
    });

    //Future deleteLocation(int id) async
    test('test deleteLocation', () async {
      // TODO
    });

    //Future<List<LocationDTO>> getAllLocations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String addressTextPeriodContains, String addressTextPeriodDoesNotContain, String addressTextPeriodEquals, String addressTextPeriodNotEquals, bool addressTextPeriodSpecified, List<String> addressTextPeriodIn, List<String> addressTextPeriodNotIn, String landmarkPeriodContains, String landmarkPeriodDoesNotContain, String landmarkPeriodEquals, String landmarkPeriodNotEquals, bool landmarkPeriodSpecified, List<String> landmarkPeriodIn, List<String> landmarkPeriodNotIn, double latitudePeriodGreaterThan, double latitudePeriodLessThan, double latitudePeriodGreaterThanOrEqual, double latitudePeriodLessThanOrEqual, double latitudePeriodEquals, double latitudePeriodNotEquals, bool latitudePeriodSpecified, List<double> latitudePeriodIn, List<double> latitudePeriodNotIn, double longitudePeriodGreaterThan, double longitudePeriodLessThan, double longitudePeriodGreaterThanOrEqual, double longitudePeriodLessThanOrEqual, double longitudePeriodEquals, double longitudePeriodNotEquals, bool longitudePeriodSpecified, List<double> longitudePeriodIn, List<double> longitudePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, List<int> wardIdPeriodIn, List<int> wardIdPeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
    test('test getAllLocations', () async {
      // TODO
    });

    //Future<LocationDTO> getLocation(int id) async
    test('test getLocation', () async {
      // TODO
    });

    //Future<LocationDTO> partialUpdateLocation(int id, LocationDTO locationDTO) async
    test('test partialUpdateLocation', () async {
      // TODO
    });

    //Future<LocationDTO> updateLocation(int id, LocationDTO locationDTO) async
    test('test updateLocation', () async {
      // TODO
    });

  });
}
