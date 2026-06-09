CLASS lhc_zat_c_travel_fiori DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zat_c_travel_fiori RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zat_c_travel_fiori RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zat_c_travel_fiori.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zat_c_travel_fiori.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zat_c_travel_fiori.

    METHODS read FOR READ
      IMPORTING keys FOR READ zat_c_travel_fiori RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zat_c_travel_fiori.

      methods map_data IMPORTING im_data type zat_c_travel_fiori
      returning value(r_bapi_data) type /dmo/s_travel_in.

ENDCLASS.

CLASS lhc_zat_c_travel_fiori IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.
    DATA: ls_travel_in  TYPE /dmo/s_travel_in,
          ls_travel_out TYPE /dmo/travel,
          lt_messages   TYPE /dmo/t_message.

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<fs_travel_create>).
*    data: ls_type type ZAT_C_TRAVEL_FIORI.
*   MOVE-CORRESPONDING <fs_travel_create> to ls_type.
*   ls_travel_in = map_data( im_data =  ls_type ).
*   These 3 statements can be reomved by nelow single statement.

   ls_travel_in = map_data( im_data = corresponding  #( <fs_travel_create> ) ).
      CALL FUNCTION '/DMO/FLIGHT_TRAVEL_CREATE'
        EXPORTING
          is_travel   = ls_travel_in
*         it_booking  =
*         it_booking_supplement =
*         iv_numbering_mode     =
        IMPORTING
          es_travel   = ls_travel_out
*         et_booking  =
*         et_booking_supplement =
          et_messages = lt_messages.

      if lt_messages is INITIAL.
      insert value #( %cid = <fs_travel_create>-%cid
      travelid = ls_travel_out-travel_id )
      into table mapped-zat_c_travel_fiori.
      else.
      loop at lt_messages TRANSPORTING NO FIELDS where msgty = 'E' or msgty = 'A'.
            insert value #( %cid = <fs_travel_create>-%cid
                           ) into table failed-zat_c_travel_fiori.
      endloop.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD update.
    data: lt_messages TYPE /dmo/t_message.
  data: ls_travel_in type /dmo/s_travel_in,
      ls_travel_inx type /dmo/s_travel_inx.

  loop at entities ASSIGNING FIELD-SYMBOL(<fs_to_update>).
  ls_travel_in = map_data( im_data = CORRESPONDING #( <fs_to_update> ) ).

  ls_travel_inx-agency_id = xsdbool( <fs_to_update>-%control-AgencyId = cl_abap_behv=>flag_changed ).
  ls_travel_inx-begin_date = xsdbool( <fs_to_update>-%control-BeginDate = cl_abap_behv=>flag_changed ).
  ls_travel_inx-booking_fee = xsdbool( <fs_to_update>-%control-BookingFee = cl_abap_behv=>flag_changed ).
  ls_travel_inx-currency_code = xsdbool( <fs_to_update>-%control-CurrencyCode = cl_abap_behv=>flag_changed ).
  ls_travel_inx-customer_id = xsdbool( <fs_to_update>-%control-CustomerId = cl_abap_behv=>flag_changed ).
 ls_travel_inx-description = xsdbool( <fs_to_update>-%control-Description = cl_abap_behv=>flag_changed ).
 ls_travel_inx-end_date = xsdbool( <fs_to_update>-%control-EndDate = cl_abap_behv=>flag_changed ).
 ls_travel_inx-status = xsdbool( <fs_to_update>-%control-Status = cl_abap_behv=>flag_changed ).
 ls_travel_inx-total_price = xsdbool( <fs_to_update>-%control-TotalPrice = cl_abap_behv=>flag_changed ).
 ls_travel_inx-travel_id = <fs_to_update>-TravelId.

   call FUNCTION '/DMO/FLIGHT_TRAVEL_UPDATE'
     EXPORTING
       is_travel              = ls_travel_in
       is_travelx             = ls_travel_inx
*       it_booking             =
*       it_bookingx            =
*       it_booking_supplement  =
*       it_booking_supplementx =
     IMPORTING
*       es_travel              =
*       et_booking             =
*       et_booking_supplement  =
       et_messages            = lt_messages
     .

        if lt_messages is INITIAL.
*      insert value #( %cid = <fs_travel_create>-%cid
*      travelid = ls_travel_out-travel_id )
*      into table mapped-zat_c_travel_fiori.
      else.
      loop at lt_messages TRANSPORTING NO FIELDS where msgty = 'E' or msgty = 'A'.
            insert value #( travelid = <fs_to_update>-TravelId
                           ) into table failed-zat_c_travel_fiori.
      endloop.
      ENDIF.
  endloop.
  ENDMETHOD.

  METHOD delete.
  data: lt_messages TYPE /dmo/t_message.
  LOOP at keys ASSIGNING FIELD-SYMBOL(<fs_to_delete>).
   call FUNCTION '/DMO/FLIGHT_TRAVEL_DELETE'
     EXPORTING
       iv_travel_id = <fs_to_delete>-travelid
     IMPORTING
       et_messages  =  lt_messages
     .
      if lt_messages is INITIAL.
*      insert value #( %cid = <fs_travel_create>-%cid
*      travelid = ls_travel_out-travel_id )
*      into table mapped-zat_c_travel_fiori.
      else.
      loop at lt_messages TRANSPORTING NO FIELDS where msgty = 'E' or msgty = 'A'.
            insert value #(            travelid = <fs_to_delete>-travelid
                           ) into table failed-zat_c_travel_fiori.
      endloop.
      ENDIF.
  endloop.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD map_data.
  r_bapi_data-agency_id = im_data-AgencyId.
  r_bapi_data-begin_date = im_data-BeginDate.
  r_bapi_data-booking_fee = im_data-BookingFee.
  r_bapi_data-currency_code = im_data-CurrencyCode.
  r_bapi_data-customer_id = im_data-CustomerId.
  r_bapi_data-description = im_data-Description.
  r_bapi_data-end_date = im_data-EndDate.
  r_bapi_data-status = im_data-Status.
  r_bapi_data-total_price = im_data-TotalPrice.
  r_bapi_data-travel_id = im_data-TravelId.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZAT_C_TRAVEL_FIORI DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZAT_C_TRAVEL_FIORI IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  call FUNCTION '/DMO/FLIGHT_TRAVEL_SAVE'
    .
  ENDMETHOD.

  METHOD cleanup.
    DATA : lv_test type char03.
    lv_test = 'ABC'.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
