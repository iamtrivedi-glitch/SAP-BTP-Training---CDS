CLASS zat_eml_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .


  PUBLIC SECTION.
    DATA: gt_record    TYPE TABLE OF zat_m_travel,
          lv_operation TYPE char1 VALUE 'D'.

    DATA lt_create TYPE TABLE FOR CREATE zat_m_travel.
    DATA lt_delete TYPE TABLE FOR DELETE zat_m_travel.
    DATA lt_update TYPE TABLE FOR UPDATE zat_m_travel.
    INTERFACES: if_oo_adt_classrun.
    METHODS create_data.
    METHODS update_data.
    METHODS read_data.
    METHODS delete_data.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zat_eml_class IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    CASE lv_operation.
      WHEN 'I'.
        CALL METHOD create_data.
        out->write(
          EXPORTING
            data   = lt_create
            name   = 'Created Records'
*          RECEIVING
*            output =
        ).
      WHEN 'U'.
        CALL METHOD update_data.
        out->write(
  EXPORTING
    data   = lt_update
    name   = 'Updated Records'
*          RECEIVING
*            output =
).
      WHEN 'D'.
        CALL METHOD delete_data.
        out->write(
  EXPORTING
    data   = lt_delete
    name   = 'Deleted Records'
*          RECEIVING
*            output =
).
      WHEN 'R'.
*        CALL METHOD read_data.
        READ ENTITIES OF zat_m_travel
ENTITY ZAT_M_Travel
ALL FIELDS
WITH VALUE #(
 ( TravelId = '11000002'
 %control = VALUE #(
 TravelId     = if_abap_behv=>mk-on
  AgencyId     = if_abap_behv=>mk-on
    Description  = if_abap_behv=>mk-on
   Status       = if_abap_behv=>mk-on
    ) )
)
RESULT DATA(lt_result)
FAILED DATA(lt_failed).

        out->write(
      EXPORTING
        data   = lt_result
        name   = 'Read Records'
*          RECEIVING
*            output =
    ).
    ENDCASE.
  ENDMETHOD.

  METHOD create_data.


    lt_create = VALUE #(
     (
       %cid         = 'TR1'
       TravelId     = '11000006'
       AgencyId     = '070001'
       CustomerId   = '000001'
       BeginDate    = cl_abap_context_info=>get_system_date( )
       EndDate      = cl_abap_context_info=>get_system_date( ) + 5
       BookingFee   = '100'
       TotalPrice   = '1000'
       CurrencyCode = 'USD'
       Description  = 'Business Trip'
       Status       = 'O'

          %control = VALUE #(
      TravelId     = if_abap_behv=>mk-on
      AgencyId     = if_abap_behv=>mk-on
      CustomerId   = if_abap_behv=>mk-on
      CurrencyCode = if_abap_behv=>mk-on
       BeginDate    = if_abap_behv=>mk-on
       EndDate      = if_abap_behv=>mk-on
       BookingFee   = if_abap_behv=>mk-on
       TotalPrice   = if_abap_behv=>mk-on
*       CurrencyCode = if_abap_behv=>mk-on
       Description  = if_abap_behv=>mk-on
       Status       = if_abap_behv=>mk-on
       )
     )


    ).

    MODIFY ENTITIES OF zat_m_travel
    ENTITY ZAT_M_Travel
    CREATE FROM lt_create
    FAILED DATA(lt_failed)
    REPORTED DATA(lt_reported)
    MAPPED DATA(lt_mapped).


    IF lt_failed IS NOT INITIAL.
*      gt_failed = lt_failed.

    ELSE.

      COMMIT ENTITIES.
    ENDIF.
  ENDMETHOD.

  METHOD read_data.
    READ ENTITIES OF zat_m_travel
    ENTITY ZAT_M_Travel
    ALL FIELDS
    WITH VALUE #(
     ( TravelId = '11000003'
     %control = VALUE #(
     TravelId     = if_abap_behv=>mk-on
      AgencyId     = if_abap_behv=>mk-on
        Description  = if_abap_behv=>mk-on
       Status       = if_abap_behv=>mk-on
        ) )
    )
    RESULT DATA(lt_result)
    FAILED DATA(lt_failed).
  ENDMETHOD.

  METHOD update_data.


    lt_update = VALUE #(
     (
       TravelId   = '11000003'
       Description = 'Updated Description'


      %control = VALUE #(
       Description  = if_abap_behv=>mk-on
       )
     )
    ).

    MODIFY ENTITIES OF zat_m_travel
    ENTITY ZAT_M_Travel
    UPDATE FROM lt_update
    FAILED DATA(lt_failed)
    REPORTED DATA(lt_reported).

    IF lt_failed IS NOT INITIAL.
*      gt_failed = lt_failed.

    ELSE.
      COMMIT ENTITIES.
    ENDIF.
  ENDMETHOD.

  METHOD delete_data.


    lt_delete = VALUE #(
     (
       TravelId   = '11000004'
     )
    ).

    MODIFY ENTITIES OF zat_m_travel
    ENTITY ZAT_M_Travel
    DELETE FROM lt_delete
    FAILED DATA(lt_failed)
    REPORTED DATA(lt_reported).

    IF lt_failed IS NOT INITIAL.
*      gt_failed = lt_failed.

    ELSE.
      COMMIT ENTITIES.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
