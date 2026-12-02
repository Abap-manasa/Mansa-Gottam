CLASS LHC_ZR_06ACONN DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR MYCONNECTION
        RESULT result,
      validateSemantic FOR VALIDATE ON SAVE
            IMPORTING keys FOR MYCONNECTION~validateSemantic.
ENDCLASS.

CLASS LHC_ZR_06ACONN IMPLEMENTATION.



  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD validateSemantic.

  READ ENTITIES OF zr_06aconn in LOCAL MODE
    ENTITY MYCONNECTION FIELDS ( uuid carrierid connectionid )
    WITH CORRESPONDING #( keys )
    RESULT DATA(connection).

    LOOP AT connection INTO DATA(connections).
        SELECT
        from z06aconn
        fields uuid
        where carrier_id = @connections-carrierid
        AND   connection_id = @connections-connectionid
        and   uuid  <> @connections-uuid

        union

        SELECT
        from z06aconn_d
        fields uuid
        where carrierid = @connections-carrierid
        AND   connectionid = @connections-connectionid
        and   uuid  <> @connections-uuid


        into TABLE @DATA(checktbl).

        IF checktbl IS NOT INITIAL.
            DATA(msg) = me->new_message(
                          id       = 'ZS4D400_06'
                          number   = '003'
                          severity = ms-error
                          v1       = connections-carrierid
                          v2       = connections-connectionid
*                          v3       =
*                          v4       =
                        ).

*                    to show message to the user on the ui
               DATA rep_record LIKE LINE OF reported-myconnection.
                    rep_record-%tky = connections-%tky.
                    rep_record-%msg = msg.
                    rep_record-%element-carrierid = connections-carrierid.
                    rep_record-%element-connectionid = connections-connectionid.

                    APPEND rep_record to    reported-myconnection.



*                    telling the database not to save the data into the database
                    DATA fail_rec LIKE LINE OF failed-myconnection.
                    fail_rec-%tky = connections-%tky.

                    APPEND fail_rec to    failed-myconnection.



        ENDIF.



    ENDLOOP.



  ENDMETHOD.

ENDCLASS.
