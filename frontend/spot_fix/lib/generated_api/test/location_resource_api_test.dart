import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for LocationResourceApi
void main() {
  final instance = Openapi().getLocationResourceApi();

  group(LocationResourceApi, () {
    //Future<int> countLocations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String addressTextPeriodContains, String addressTextPeriodDoesNotContain, String addressTextPeriodEquals, String addressTextPeriodNotEquals, bool addressTextPeriodSpecified, BuiltList<String> addressTextPeriodIn, BuiltList<String> addressTextPeriodNotIn, String landmarkPeriodContains, String landmarkPeriodDoesNotContain, String landmarkPeriodEquals, String landmarkPeriodNotEquals, bool landmarkPeriodSpecified, BuiltList<String> landmarkPeriodIn, BuiltList<String> landmarkPeriodNotIn, double latitudePeriodGreaterThan, double latitudePeriodLessThan, double latitudePeriodGreaterThanOrEqual, double latitudePeriodLessThanOrEqual, double latitudePeriodEquals, double latitudePeriodNotEquals, bool latitudePeriodSpecified, BuiltList<double> latitudePeriodIn, BuiltList<double> latitudePeriodNotIn, double longitudePeriodGreaterThan, double longitudePeriodLessThan, double longitudePeriodGreaterThanOrEqual, double longitudePeriodLessThanOrEqual, double longitudePeriodEquals, double longitudePeriodNotEquals, bool longitudePeriodSpecified, BuiltList<double> longitudePeriodIn, BuiltList<double> longitudePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, BuiltList<int> wardIdPeriodIn, BuiltList<int> wardIdPeriodNotIn, bool distinct }) async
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

    //Future<BuiltList<LocationDTO>> getAllLocations({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String addressTextPeriodContains, String addressTextPeriodDoesNotContain, String addressTextPeriodEquals, String addressTextPeriodNotEquals, bool addressTextPeriodSpecified, BuiltList<String> addressTextPeriodIn, BuiltList<String> addressTextPeriodNotIn, String landmarkPeriodContains, String landmarkPeriodDoesNotContain, String landmarkPeriodEquals, String landmarkPeriodNotEquals, bool landmarkPeriodSpecified, BuiltList<String> landmarkPeriodIn, BuiltList<String> landmarkPeriodNotIn, double latitudePeriodGreaterThan, double latitudePeriodLessThan, double latitudePeriodGreaterThanOrEqual, double latitudePeriodLessThanOrEqual, double latitudePeriodEquals, double latitudePeriodNotEquals, bool latitudePeriodSpecified, BuiltList<double> latitudePeriodIn, BuiltList<double> latitudePeriodNotIn, double longitudePeriodGreaterThan, double longitudePeriodLessThan, double longitudePeriodGreaterThanOrEqual, double longitudePeriodLessThanOrEqual, double longitudePeriodEquals, double longitudePeriodNotEquals, bool longitudePeriodSpecified, BuiltList<double> longitudePeriodIn, BuiltList<double> longitudePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, BuiltList<int> wardIdPeriodIn, BuiltList<int> wardIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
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
