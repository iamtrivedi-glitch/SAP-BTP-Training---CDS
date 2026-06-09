CLASS lhc_booking DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS calculatetotalflightprice FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Booking~calculatetotalflightprice.

ENDCLASS.

CLASS lhc_booking IMPLEMENTATION.

  METHOD calculatetotalflightprice.

    IF keys IS NOT INITIAL.
      zat_aux_class=>calculate_price(  it_travel_id = VALUE #( FOR GROUPS <booking> OF booking_keys IN
      keys GROUP BY booking_keys-travelid WITHOUT MEMBERS ( <booking> ) ) ).
    ENDIF.


  ENDMETHOD.

ENDCLASS.

CLASS lhc_ZAT_M_Travel DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR ZAT_M_Travel RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR ZAT_M_Travel RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Travel RESULT result.
    METHODS createtravelbytemplate FOR MODIFY
      IMPORTING keys FOR ACTION travel~createtravelbytemplate RESULT result.
    METHODS approvetravel FOR MODIFY
      IMPORTING keys FOR ACTION travel~approvetravel RESULT result.

    METHODS rejecttravel FOR MODIFY
      IMPORTING keys FOR ACTION travel~rejecttravel RESULT result.
    METHODS validatestatus FOR VALIDATE ON SAVE
      IMPORTING keys FOR travel~validatestatus.
*    METHODS calctotalflightprice FOR DETERMINE ON MODIFY
*      IMPORTING keys FOR travel~calctotalflightprice.

ENDCLASS.

CLASS lhc_ZAT_M_Travel IMPLEMENTATION.

  METHOD get_instance_authorizations.

  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD get_instance_features.
*  below logic for travel id field that is instance
* Step 1  Read the BO using its key with the help of EML
    READ ENTITY zat_m_travel FROM VALUE #( FOR keyval IN keys ( %key = keyval-%key
    %control-Travelid = if_abap_behv=>mk-on
    %control-status = if_abap_behv=>mk-on  ) ) RESULT DATA(lt_travel).

* Step 2 pass the value to the result
    result = VALUE #( FOR ls_travel IN lt_travel ( %key = ls_travel-%key
    %field-Travelid = if_abap_behv=>fc-f-read_only
*End of travelid logic


* Below logic for making button approveTravel and RejectTravel visible and invisible.
* When the status is A, then disable approve button. else enable it. And note we are direclty passing it to the result, along with travel id
        %features-%action-approveTravel = COND #( WHEN ls_travel-status = 'A' THEN if_abap_behv=>fc-o-disabled ELSE
        if_abap_behv=>fc-o-enabled )

* When status R then disable reject button, else enable it.
    %features-%action-rejectTravel = COND #( WHEN ls_travel-status = 'X' THEN if_abap_behv=>fc-o-disabled ELSE
        if_abap_behv=>fc-o-enabled )

    ) ).
  ENDMETHOD.



  METHOD createTravelBytemplate.
* Step 1 for custom button, first identify the maximum travel id count that exists in the database
    SELECT MAX( travel_id ) FROM /dmo/travel INTO @DATA(lv_max_travel_id).
*  Step 2 read the instance travel using EML
    READ ENTITY zat_m_travel FROM VALUE #(  FOR keyval IN keys ( %key = keyval-%key
    %control-Agencyid = if_abap_behv=>mk-on
    %control-begindate = if_abap_behv=>mk-on
    %control-BookingFee = if_abap_behv=>mk-on
    %control-CurrencyCode = if_abap_behv=>mk-on
    %control-CustomerId = if_abap_behv=>mk-on
    %control-Description = if_abap_behv=>mk-on
    %control-Status = if_abap_behv=>mk-on
    %control-TotalPrice = if_abap_behv=>mk-on
    %control-Travelid = if_abap_behv=>mk-on
    %control-EndDate = if_abap_behv=>mk-on
    ) ) RESULT DATA(lt_result).

* Step 3: create new travel instance. pass the travel id = travel id + 1 and other instance value to this new instance
    DATA : lt_create TYPE TABLE FOR CREATE zat_m_travel.
    lt_create = VALUE #( FOR ls_row IN lt_result INDEX INTO idx (
    Travelid = lv_max_travel_id + 1
    Agencyid = ls_row-Agencyid
    begindate = ls_row-begindate
    BookingFee = ls_row-BookingFee
    CurrencyCode = ls_row-CurrencyCode
    CustomerId = ls_row-Customerid
    Description = ls_row-Description
    Status = ls_row-Status
    TotalPrice = ls_row-TotalPrice
    Enddate = ls_row-Enddate

    %control = VALUE #(
    AgencyId = if_abap_behv=>mk-on
    begindate = if_abap_behv=>mk-on
    BookingFee = if_abap_behv=>mk-on
    CurrencyCode = if_abap_behv=>mk-on
    CustomerId = if_abap_behv=>mk-on
    Description = if_abap_behv=>mk-on
    Status = if_abap_behv=>mk-on
    TotalPrice = if_abap_behv=>mk-on

    Travelid = if_abap_behv=>mk-on
    EndDate = if_abap_behv=>mk-on )
    ) ).

* Step 4: modify the view with the instance entity
    MODIFY ENTITIES OF zat_m_travel
    ENTITY travel
    CREATE FROM lt_create
    MAPPED mapped
    FAILED failed
    REPORTED reported.

* Step 5: pass the data to the screen
    result = VALUE #( FOR ls_create IN lt_create INDEX INTO idx1 ( %cid_ref = keys[ idx1 ]-%cid_ref
    %key = Keys[ idx1 ]-%key
    %param = CORRESPONDING #( ls_create ) ) ).



  ENDMETHOD.

  METHOD approveTravel.
*  When the approve button is clicked EML update statement is needed to change the Status to Approved 'A'
    MODIFY ENTITIES OF ZAT_M_Travel
    ENTITY Travel
    UPDATE FROM VALUE #( FOR key IN keys ( Travelid = key-Travelid
    status = 'A'
    %control-status = if_abap_behv=>mk-on ) ).

* Read and return the updated travel instance
    READ ENTITY zat_m_travel FROM VALUE #(  FOR keyval IN keys ( Travelid = keyval-Travelid
    %control-Agencyid = if_abap_behv=>mk-on
    %control-begindate = if_abap_behv=>mk-on
    %control-BookingFee = if_abap_behv=>mk-on
    %control-CurrencyCode = if_abap_behv=>mk-on
    %control-CustomerId = if_abap_behv=>mk-on
    %control-Description = if_abap_behv=>mk-on
    %control-Status = if_abap_behv=>mk-on
    %control-TotalPrice = if_abap_behv=>mk-on
    %control-Travelid = if_abap_behv=>mk-on
    %control-EndDate = if_abap_behv=>mk-on
    ) ) RESULT DATA(lt_travel).

*  Pass the data to screen
    result = VALUE #( FOR ls_travel IN lt_travel ( Travelid = ls_travel-Travelid
    %param = ls_travel ) ).
  ENDMETHOD.

  METHOD rejectTravel.
*  When the reject button is clicked EML update statement is needed to change the Status to Rejected 'X'
    MODIFY ENTITIES OF ZAT_M_Travel
    ENTITY Travel
    UPDATE FROM VALUE #( FOR key IN keys ( Travelid = key-Travelid
    status = 'X'
    %control-status = if_abap_behv=>mk-on ) ).

* Read and return the updated travel instance
    READ ENTITY zat_m_travel FROM VALUE #(  FOR keyval IN keys ( Travelid = keyval-Travelid
    %control-Agencyid = if_abap_behv=>mk-on
    %control-begindate = if_abap_behv=>mk-on
    %control-BookingFee = if_abap_behv=>mk-on
    %control-CurrencyCode = if_abap_behv=>mk-on
    %control-CustomerId = if_abap_behv=>mk-on
    %control-Description = if_abap_behv=>mk-on
    %control-Status = if_abap_behv=>mk-on
    %control-TotalPrice = if_abap_behv=>mk-on
    %control-Travelid = if_abap_behv=>mk-on
    %control-EndDate = if_abap_behv=>mk-on
    ) ) RESULT DATA(lt_travel).

*  Pass the data to screen
    result = VALUE #( FOR ls_travel IN lt_travel ( Travelid = ls_travel-Travelid
    %param = ls_travel ) ).
  ENDMETHOD.

  METHOD validateStatus.
* step 1 read the entity data for the travel id
* "for ls_row in keys" is like "loop keys into ls_row"
* Both read statements should work, uncommented and commented.
    READ ENTITIES OF zat_m_travel
    IN LOCAL MODE
    ENTITY travel
    FIELDS ( status )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_status)
    FAILED DATA(lt_failed) REPORTED DATA(lt_reported).
*READ ENTIty zat_m_travel from value #( for ls_row in keys ( Travelid = ls_row-Travelid
*%control-Status = if_abap_behv=>mk-on ) ) result data(lt_status) failed data(lt_failed) reported data(lt_reported).
* step 2, check if the status is correct or not
    LOOP AT lt_status INTO DATA(ls_status).
      CASE ls_status-Status.
        WHEN 'N' OR 'A' OR 'X'.
        WHEN OTHERS.
          APPEND VALUE #( %tky = ls_status-%tky ) TO failed-travel.
          APPEND VALUE #( %tky = ls_status-%tky
                          %msg = new_message(
                          id = /dmo/cx_flight_legacy=>status_is_not_valid-msgid
                          number = /dmo/cx_flight_legacy=>status_is_not_valid-msgno
                          severity = if_abap_behv_message=>severity-error
                          ) ) TO reported-travel .

      ENDCASE.
    ENDLOOP.
  ENDMETHOD.

*  METHOD calctotalflightprice.
*   if keys is not initial.
*   zat_aux_class=>calculate_price(  it_travel_id = value #( for groups <booking> of booking_keys in
*  keys group by booking_keys-travelid without MEMBERS ( <booking> ) ) ).
*  endif.
*
*  ENDMETHOD.

ENDCLASS.
