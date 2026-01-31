Geocoder.configure(
  lookup: :geoapify,
  api_key: Rails.application.credentials.geoapify_api_key,
  params: {
    type: 'postcode',
    filter: 'countrycode:us'
  }
)
