@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view'
@Metadata.ignorePropagatedAnnotations: true
define view entity z06_i_connection 
    as select from /dmo/connection as conni
    
    association [1..1] to /DMO/I_Carrier as _Airline            on $projection.AirlineID = _Airline.AirlineID
  association [1..1] to /DMO/I_Airport as _DepartureAirport   on $projection.DepartureAirport = _DepartureAirport.AirportID
  association [1..1] to /DMO/I_Airport as _DestinationAirport on $projection.DestinationAirport = _DestinationAirport.AirportID
{

     key conni.carrier_id as AirlineID,
    key conni.connection_id as ConnectionId,
        conni.airport_from_id as DepartureAirport,
        conni.airport_to_id as DestinationAirport,
        conni.departure_time as DepartureTime,
        conni.arrival_time as ArrivalTime,
        conni.distance as Distance,
        conni.distance_unit as DistanceUnit,
        
//        Association
        _Airline,
        _DepartureAirport,
        _DestinationAirport
        
        
}
