# Complete documentation for silver_airports table

This table is generated with data from bronze_airports. It cleans the source table and passes a series of tests to assess integrity.

{% docs airport_ident_doc %}

This is a **critical** column. It is the singular column which identifies every airport and is unique to each airport, even if closed. (__business key__).

It is also used in relation with other tables in the star schema:
- silver_comments
- silver_runways

{% enddocs %}