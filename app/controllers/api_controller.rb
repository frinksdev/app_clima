require 'net/http'
require 'json'

class ApiController < ApplicationController
    def form
    end

    def index
    end

    def get_location
        query = params[:cpostal]

        key = ENV['API_KEY']

        url=URI("http://api.openweathermap.org/geo/1.0/zip?zip=#{query},MX&appid=#{key}")

        res = Net::HTTP.get_response(url)
        data=JSON.parse(res.body)

        if data.present?
            weather_url = URI("https://api.openweathermap.org/data/2.5/weather?lat=#{data["lat"]}&lon=#{data["lon"]}&lang=es&units=metric&appid=#{key}")

            weath_result = Net::HTTP.get_response(weather_url)
            @location_details=JSON.parse(weath_result.body)

            @results=data
        else
            @not_found = true
        end

        render :index
    end
end