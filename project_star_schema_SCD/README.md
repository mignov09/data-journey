bussiness context:

it was created a databe for a shop , that contain 
a product,dates,store and customers tables than 



star schema :





                        ------------------
                        - DIM_CLIENTES   -
                        ------------------

                                ^
                                |
------------------       ------------------       ------------------
-   DIM_TIENDA    - <-- - fact_table_ventas -->   - DIM_PRODUCTO   -       
------------------       ------------------       ------------------
                                 |                           
                                 v             
                        ------------------
                        -    DIM_FECHAS  -
                        ------------------                         


SCD(Slow changing type 1) for table DIM_FECHA,DIM_TIENDA,DIM_PRODUCTO was selected due we need a the data did not requier any efective date,
,is_current or end_date

SCD(Slow changing type 2) for table DIM_CLIENTES was selected due we need a history from a any change 
of our customers 

