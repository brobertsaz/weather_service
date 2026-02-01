# README

## Project Setup

- run `bundle` # for the gem installs
- run `rails db:create` # not used but needs to be created
- run `rails dev:cache` # should create a tmp/caching-dev.txt file - needed for dev caching
- run `rails specs` # runs the tests
- run `rails s` # starts rails server
- visit `localhost:3000` and search by zipcode

## Architecture

### WeatherService

The WeatherService is responsible for fetching the forecast data from the Open-Meteo API

- Accepts location_params as zipcode (see Project Decisions)
- Geocodes zip to coords and gets time zone
- returns a normalized forcast as a hash

### WeatherServiceController

- takes in zipcode params, calls weather service and reders the response
- uses the `index view` for the form and renders with `show view`

### Caching

- caches the forecast data for 30 minutes
- cache key format is: `forecast_#{@location_params}` (zipcode)

## Project Decisions

- test said must take address but most weather sites use zipcodes
  - we can add in address parsing instead of just using the zipcode if desired
  - freeform address entry is susceptable to errors
- project was create with postgresql dd
  - this is not used but would be used if user wanted to save forecasts etc
- more specs could have been created for the views and controller
- views are minimal - used bootstrap CDN for basic styling

## Take home assignment

### Requirements

- Must be done in Ruby on Rails
- Accept an address as input
- Retrieve forecast data for the given address. This should include, at minimum, the
current temperature (Bonus points - Retrieve high/low and/or extended forecast)
- Display the requested forecast details to the user
- Cache the forecast details for 30 minutes for all subsequent requests by zip codes.
Display indicator if result is pulled from cache.
Assumptions:
- This project is open to interpretaKon
- Functionality is a priority over form
- If you get stuck, complete as much as you can
Submission:
- Use a public source code repository (GitHub, etc) to store your code
- Send us the link to your completed code
