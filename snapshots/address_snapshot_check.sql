--if any address change for unique customer_id it will create a snapshot and will add extra column

{% snapshot address_snapshot_check %}

    {{
        config(
          target_schema='snapshots',
          strategy='check',
          unique_key='customer_id',
          check_cols=['address'],
        )
    }}

    select * from raw_data.customer

{% endsnapshot %}