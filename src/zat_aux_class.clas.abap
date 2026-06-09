CLASS zat_aux_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES:tt_travel_id TYPE TABLE OF /dmo/travel_id.
    CLASS-METHODS calculate_price IMPORTING it_travel_id TYPE tt_travel_id.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zat_aux_class IMPLEMENTATION.
  METHOD calculate_price.
    "1.read the relavant travel data-root entity
    READ ENTITIES OF zAT_M_travel
    ENTITY travel
    FROM VALUE #( FOR lv_travel_id IN it_travel_id ( Travelid = lv_travel_id
    %control-Currencycode = if_abap_behv=>mk-on ) )
    RESULT DATA(lt_travel_calc).
    "2 .Read all the bookings inside that travel id based on assosiations
    READ ENTITIES OF zat_m_travel ENTITY zat_m_travel BY \_booking FROM VALUE #(  FOR lv_travel_id IN it_travel_id (
     travelid = lv_travel_id
     %control-Currencycode = if_abap_behv=>mk-on
     %control-FlightPrice = if_abap_behv=>mk-on
     %control-BookingId = if_abap_behv=>mk-on
     ) ) RESULT DATA(lt_booking_prices).
    "3 loop at all bookings
    "4 1 check if currency of each booking is same as travel currency "if same just add
    "if not same -currency conversion
    LOOP AT lt_booking_prices INTO DATA(ls_booking) GROUP BY ls_booking-travelid INTO DATA(ls_travel_key).
      ASSIGN lt_travel_calc[ KEY entity COMPONENTS travelid = ls_travel_key ] TO FIELD-SYMBOL(<fs_travel>).
      CLEAR <fs_travel>-totalprice.
      LOOP AT GROUP ls_travel_key INTO DATA(ls_booking_result) GROUP BY ls_booking_result-Currencycode INTO DATA(lv_curr).
        DATA(total_booking_price) = VALUE /dmo/total_price(  ).
        LOOP AT GROUP lv_curr INTO DATA(ls_booking_line).
          total_booking_price += ls_booking_line-FlightPrice.
        ENDLOOP.
        IF lv_curr = <fs_travel>-Currencycode.
          <fs_travel>-totalprice += total_booking_price.
        ELSE.
          /dmo/cl_flight_amdp=>convert_currency(
          EXPORTING
          iv_amount = total_booking_price
          iv_currency_code_source = lv_curr
          iv_exchange_rate_date = cl_abap_context_info=>get_system_date(  )
          iv_currency_code_target = <fs_travel>-Currencycode
          IMPORTING
          ev_amount = DATA(converted_amount)
           ).
          <fs_travel>-totalprice += converted_amount.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
    MODIFY ENTITIES OF zat_m_travel ENTITY travel  UPDATE FROM VALUE #( FOR travel IN lt_travel_calc (
    travelid = travel-travelid
    TotalPrice = travel-TotalPrice
    %control-TotalPrice = if_abap_behv=>mk-on

      ) ).
    ENDMETHOD.

ENDCLASS.
