global class WeatherService {
     global static String getWeather(Decimal latitude, Decimal longitude) {
        // Get API key securely from Custom Setting
        Config__c config = Config__c.getOrgDefaults();
        String apiKey = config.API_Key__c;
        

        // Build the URL
        String endpoint = '/data/2.5/weather';
        String params = 'lat=' + latitude + '&lon=' + longitude + '&appid=' + config.API_Key__c;

        // Named Credential callout
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:OpenWeatherMap' + endpoint + '?' + params);
        req.setMethod('GET');
        req.setTimeout(60000); // 60 seconds

        Http http = new Http();
        HttpResponse res = http.send(req);

        if (res.getStatusCode() == 200) {
            return res.getBody();
        } else {
           return 'Failed';
        }
    }
}
