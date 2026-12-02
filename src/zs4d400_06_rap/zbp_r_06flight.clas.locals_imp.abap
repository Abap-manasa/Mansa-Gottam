CLASS LHC_ZR_06FLIGHT DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR FLIGHT
        RESULT result,
      validatePrice FOR VALIDATE ON SAVE
            keys FOR FLIGHT~validatePrice,
      validateCurrencyCode FOR VALIDATE ON SAVE
            keys FOR FLIGHT~validateCurrencyCode.  " here we have to add IMPORTING keyword
ENDCLASS.

CLASS LHC_ZR_06FLIGHT IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD validatePrice.
*  here we have to write validation for price

 DATA failed_record   LIKE LINE OF failed-flight.
 DATA reported_record LIKE LINE OF reported-flight.

READ ENTITIES OF ZR_06FLIGHT IN LOCAL MODE
      ENTITY Flight
        FIELDS ( Price )
        WITH CORRESPONDING #( keys )
        RESULT DATA(flights).

   LOOP AT flights INTO DATA(flight).
     IF flight-price <= 0.

        failed_record-%tky = flight-%tky.
        APPEND failed_record TO failed-flight.

         reported_record-%tky = flight-%tky.
   reported_record-%msg = me->new_message(
                      id       = 'ZS4D400_06'
                      number   = '101'
                      severity = if_abap_behv_message=>severity-error  ).
    APPEND reported_record TO reported-flight.

ENDIF.
ENDLOOP.


  ENDMETHOD.

  METHOD validateCurrencyCode.

  DATA failed_record LIKE LINE OF failed-flight. " failed record identifies thatrecordfailed validation
  DATA reported_record LIKE line of reported-flight." inform touseror convey through error message or info

DATA exists TYPE abap_bool." stores boolean value true or false

exists = abap_false.

READ ENTITIES OF zr_06flight IN LOCAL MODE
            ENTITY flight
            FIELDS ( currencycode )
            WITH CORRESPONDING #( keys )
            RESULT DATA(flights).

LOOP AT flights INTO DATA(flight).

      SELECT SINGLE FROM i_currency
      FIELDS @abap_true
      WHERE currency = @flight-CurrencyCode
      INTO @exists. " Exists check whether records exist or not use in sql queries.

      IF exists = abap_false. " the currency code is not valid


        failed_record-%tky = flight-%tky." it is technicalkey to identify which record need to modify or update
        APPEND failed_record TO failed-flight.

        reported_record-%tky = flight-%tky.
        reported_record-%msg =
        me->new_message(
        id = 'ZS4D400_06'
        number = '102'
        severity = if_abap_behv_message=>severity-error
        v1 = flight-currencycode
        ).

        APPEND reported_record TO reported-flight.

      ENDIF.
ENDLOOP.
  ENDMETHOD.

ENDCLASS.
