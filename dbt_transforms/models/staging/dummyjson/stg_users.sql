with source as (

    select * from {{ source('dummyjson', 'raw_users') }}

),

renamed as (

    select
        id as user_id,
        firstname as first_name,
        lastname as last_name,
        maidenname as maiden_name,
        age,
        gender,
        email,
        phone,
        username,
        password,
        safe_cast(birthdate as date) as birth_date,
        image,
        bloodgroup as blood_group,
        round(cast(height as numeric), 2) as height,
        round(cast(weight as numeric), 2) as weight,
        eyecolor,
        hair.color as hair_color,
        hair.type as hair_type,
        ip,
        address.address as address,
        address.city as city,
        address.coordinates.lat as coordinates_lat,
        address.coordinates.lng as coordinates_lng,
        address.country as country,
        address.postalcode as postal_code, 
        address.state as state,
        address.stateCode as state_code,
        macaddress as mac_address,
        university,
        last_day(safe.parse_date('%m/%y', bank.cardExpire), month) as bank_card_expire,
        bank.cardNumber as bank_card_number,
        bank.cardType as bank_card_type,
        bank.currency as bank_currency,
        bank.iban as bank_iban,
        company.department as company_department,
        company.name as company_name,
        company.title as company_title,
        company.address.address as company_address,
        company.address.city as company_city,
        company.address.state as company_state,
        company.address.stateCode as company_state_code,
        company.address.postalcode as company_postal_code,
        company.address.coordinates.lat as company_coordinates_lat,
        company.address.coordinates.lng as company_coordinates_lng,
        company.address.country as company_country,
        ein,
        ssn,
        useragent as user_agent,
        crypto.coin as crypto_coin,
        crypto.wallet as crypto_wallet,
        crypto.network as crypto_network,
        role

    from source

)

select * from renamed
