CLASS zat_fill_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES: if_oo_adt_classrun.
    METHODS:  flush.
    METHODS fill_master_data.
    METHODS fill_transaction_data.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZAT_FILL_DATA IMPLEMENTATION.


  METHOD flush.
    DELETE FROM: zat_bp, zat_product, zat_so, zat_sales_item.
  ENDMETHOD.


  METHOD fill_master_data.
    DATA: lt_bp   TYPE TABLE OF zat_bp,
          lt_prod TYPE TABLE OF zat_product.
select * from zat_bp where bp_role = '02' into table @DATA(lt_bp1) .
    APPEND VALUE #( bp_id = cl_uuid_factory=>create_system_uuid( )->create_uuid_c32( )
     bp_role = '01'
     company_name = 'HANA'
     street = 'STR1'
     city = 'Hyderabad'
     Country = 'IN'
     Region = 'TL' )
     TO lt_bp.

    APPEND VALUE #( bp_id = cl_uuid_factory=>create_system_uuid( )->create_uuid_c32( )
   bp_role = '02'
   company_name = 'HANA1'
   street = 'STR1'
   city = 'Vizag'
   Country = 'IN'
   Region = 'AP' )
   TO lt_bp.

    APPEND VALUE #( product = cl_uuid_factory=>create_system_uuid( )->create_uuid_c32( )
   bp_role = '01'
   name = 'HP laptop'
   price = 125
   Currency = 'INR'
   discount = 2
   category = 'HP' )
   TO lt_prod.

    APPEND VALUE #( product = cl_uuid_factory=>create_system_uuid( )->create_uuid_c32( )
         bp_role = '01'
         name = 'DEll laptop'
         price = 110
         Currency = 'INR'
         discount = 2
         category = 'DELL' )
         TO lt_prod.

    INSERT zat_bp FROM TABLE @lt_bp.
    INSERT zat_product FROM TABLE @lt_prod.
  ENDMETHOD.


  METHOD fill_transaction_data.
    DATA :o_rand  TYPE REF TO cl_abap_random_int,
          n       TYPE i,
          seed    TYPE i,
          lt_so   TYPE TABLE OF zat_so,
          lt_so_i TYPE TABLE OF zat_Sales_item,
          lv_date TYPE timestamp.
    seed = cl_abap_random=>seed(  ).
    cl_abap_random_int=>create( EXPORTING
    seed = seed
    min = 1
    max = 2
    RECEIVING
    prng = o_rand ).
    SELECT * FROM zat_bp INTO TABLE @DATA(lt_bp).
    SELECT * FROM zat_product INTO TABLE @DATA(lt_prod).
    DO 10 TIMES.
      DATA(lv_ord_id) = cl_uuid_factory=>create_system_uuid(  )->create_uuid_c32(  ).
      n = o_rand->get_next(  ).
      READ TABLE lt_bp INTO DATA(ls_bp) INDEX n.
      APPEND VALUE #( order_id = lv_ord_id
      order_n0 = sy-index
      buyer = ls_bp-bp_id
      gross_amount = n * 100
      currency = 'INR'
      created_by = sy-uname
      created_on = lv_date
      changed_by = sy-uname
      changed_on = lv_date ) TO lt_so.
      DO 2 TIMES .
        READ TABLE lt_prod INTO DATA(ls_product) INDEX n.
        n = o_rand->get_next(  ).
        APPEND VALUE #( order_id = lv_ord_id
        item_id = cl_uuid_factory=>create_system_uuid(  )->create_uuid_c32(  )
        product = ls_product-product
        qty = n
        uom = 'PC'
  amount = n * ls_product-price
        currency = 'INR'
        created_by = sy-uname
        created_on = lv_date
        changed_by = sy-uname
        changed_on = lv_date
         ) TO lt_so_i.
      ENDDO.

    ENDDO.
    INSERT zat_so FROM TABLE @lt_so.
    INSERT zat_sales_item FROM TABLE @lt_so_i.

  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
    me->flush( ).
    me->fill_master_data( ).
    me->fill_transaction_data( ).
SELECT * from zat_bp where bp_role = '02' or bp_role = '01' into table @data(lt_bp1).


out->write(
  EXPORTING
    data   = lt_bp1
    name   = 'Business Partner'
*  RECEIVING
*    output =
).

  ENDMETHOD.
ENDCLASS.
