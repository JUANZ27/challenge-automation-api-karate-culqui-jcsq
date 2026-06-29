function fn() {
  var config = {
    baseUrl: 'https://restful-booker.herokuapp.com'
  };

  karate.configure('connectTimeout', 15000);
  karate.configure('readTimeout', 15000);
  karate.configure('ssl', true);

  return config;
}
