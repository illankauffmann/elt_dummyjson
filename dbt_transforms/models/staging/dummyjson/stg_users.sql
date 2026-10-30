with source as (

    select * from {{ source('dummyjson', 'raw_users') }}

),

renamed as (

    select
        id,
        firstname,
        lastname,
        maidenname,
        age,
        gender,
        email,
        phone,
        username,
        password,
        birthdate,
        image,
        bloodgroup,
        height,
        weight,
        eyecolor,
        hair,
        ip,
        address,
        macaddress,
        university,
        bank,
        company,
        ein,
        ssn,
        useragent,
        crypto,
        role

    from source

)

select * from renamed