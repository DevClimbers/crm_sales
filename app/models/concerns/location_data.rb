module LocationData
  COUNTRIES = {
    "MX" => "México",
    "US" => "Estados Unidos"
  }.freeze

  MEXICO_STATES = {
    "AGS" => { name: "Aguascalientes",      cities: ["Aguascalientes", "Jesús María", "San Francisco de los Romo", "Pabellón de Arteaga"] },
    "BCN" => { name: "Baja California",     cities: ["Tijuana", "Mexicali", "Ensenada", "Rosarito", "Tecate"] },
    "BCS" => { name: "Baja California Sur", cities: ["La Paz", "Cabo San Lucas", "San José del Cabo", "Loreto", "Guerrero Negro"] },
    "CAM" => { name: "Campeche",            cities: ["Campeche", "Ciudad del Carmen", "Champotón", "Calkiní", "Escárcega"] },
    "CHP" => { name: "Chiapas",             cities: ["Tuxtla Gutiérrez", "San Cristóbal de las Casas", "Tapachula", "Comitán", "Palenque", "Ocosingo"] },
    "CHH" => { name: "Chihuahua",           cities: ["Ciudad Juárez", "Chihuahua", "Delicias", "Cuauhtémoc", "Hidalgo del Parral", "Nuevo Casas Grandes"] },
    "CMX" => { name: "Ciudad de México",    cities: ["Benito Juárez", "Cuauhtémoc", "Miguel Hidalgo", "Coyoacán", "Tlalpan", "Iztapalapa", "Gustavo A. Madero", "Álvaro Obregón", "Xochimilco"] },
    "COA" => { name: "Coahuila",            cities: ["Saltillo", "Torreón", "Monclova", "Ciudad Acuña", "Piedras Negras", "Sabinas"] },
    "COL" => { name: "Colima",              cities: ["Colima", "Manzanillo", "Tecomán", "Villa de Álvarez", "Armería"] },
    "DUR" => { name: "Durango",             cities: ["Durango", "Gómez Palacio", "Lerdo", "El Salto", "Santiago Papasquiaro"] },
    "GTO" => { name: "Guanajuato",          cities: ["León", "Irapuato", "Celaya", "Salamanca", "Guanajuato", "San Miguel de Allende", "Silao", "Pénjamo"] },
    "GRO" => { name: "Guerrero",            cities: ["Acapulco", "Chilpancingo", "Zihuatanejo", "Taxco", "Iguala", "Ciudad Altamirano"] },
    "HID" => { name: "Hidalgo",             cities: ["Pachuca", "Tulancingo", "Tula de Allende", "Tizayuca", "Actopan", "Tepeji del Río"] },
    "JAL" => { name: "Jalisco",             cities: ["Guadalajara", "Zapopan", "San Pedro Tlaquepaque", "Tonalá", "Puerto Vallarta", "Lagos de Moreno", "Tepatitlán", "Ocotlán"] },
    "MEX" => { name: "Estado de México",    cities: ["Toluca", "Ecatepec", "Nezahualcóyotl", "Naucalpan", "Tlalnepantla", "Chimalhuacán", "Texcoco", "Cuautitlán Izcalli", "Chalco"] },
    "MIC" => { name: "Michoacán",           cities: ["Morelia", "Zamora", "Uruapan", "Lázaro Cárdenas", "Apatzingán", "Zitácuaro", "Sahuayo"] },
    "MOR" => { name: "Morelos",             cities: ["Cuernavaca", "Jiutepec", "Cuautla", "Temixco", "Yautepec", "Jojutla"] },
    "NAY" => { name: "Nayarit",             cities: ["Tepic", "Bahía de Banderas", "Santiago Ixcuintla", "Tuxpan", "Compostela"] },
    "NLE" => { name: "Nuevo León",          cities: ["Monterrey", "San Nicolás de los Garza", "Guadalupe", "Apodaca", "San Pedro Garza García", "General Escobedo", "Juárez", "Santa Catarina", "García"] },
    "OAX" => { name: "Oaxaca",              cities: ["Oaxaca de Juárez", "Salina Cruz", "Tuxtepec", "Juchitán de Zaragoza", "Tehuantepec", "Huajuapan de León"] },
    "PUE" => { name: "Puebla",              cities: ["Puebla", "San Andrés Cholula", "Tehuacán", "San Pedro Cholula", "Atlixco", "Izúcar de Matamoros", "Amozoc"] },
    "QRO" => { name: "Querétaro",           cities: ["Querétaro", "San Juan del Río", "El Marqués", "Corregidora", "Pedro Escobedo"] },
    "ROO" => { name: "Quintana Roo",        cities: ["Cancún", "Playa del Carmen", "Chetumal", "Tulum", "Cozumel", "Felipe Carrillo Puerto"] },
    "SLP" => { name: "San Luis Potosí",     cities: ["San Luis Potosí", "Soledad de Graciano Sánchez", "Ciudad Valles", "Matehuala", "Tamazunchale"] },
    "SIN" => { name: "Sinaloa",             cities: ["Culiacán", "Mazatlán", "Los Mochis", "Guasave", "Navolato", "Guamúchil", "El Rosario"] },
    "SON" => { name: "Sonora",              cities: ["Hermosillo", "Ciudad Obregón", "Nogales", "San Luis Río Colorado", "Navojoa", "Guaymas", "Agua Prieta"] },
    "TAB" => { name: "Tabasco",             cities: ["Villahermosa", "Cárdenas", "Comalcalco", "Huimanguillo", "Macuspana"] },
    "TAM" => { name: "Tamaulipas",          cities: ["Reynosa", "Matamoros", "Nuevo Laredo", "Tampico", "Ciudad Victoria", "Altamira", "Madero"] },
    "TLA" => { name: "Tlaxcala",            cities: ["Tlaxcala", "Apizaco", "Chiautempan", "Huamantla", "Zacatelco"] },
    "VER" => { name: "Veracruz",            cities: ["Veracruz", "Xalapa", "Coatzacoalcos", "Córdoba", "Minatitlán", "Poza Rica", "Tuxpan", "Orizaba"] },
    "YUC" => { name: "Yucatán",             cities: ["Mérida", "Umán", "Kanasín", "Progreso", "Valladolid", "Tizimín"] },
    "ZAC" => { name: "Zacatecas",           cities: ["Zacatecas", "Guadalupe", "Fresnillo", "Jerez de García Salinas", "Sombrerete"] }
  }.freeze

  US_STATES = {
    "AL" => { name: "Alabama",              cities: ["Birmingham", "Montgomery", "Huntsville", "Mobile", "Tuscaloosa", "Hoover"] },
    "AK" => { name: "Alaska",               cities: ["Anchorage", "Fairbanks", "Juneau", "Wasilla", "Sitka"] },
    "AZ" => { name: "Arizona",              cities: ["Phoenix", "Tucson", "Mesa", "Chandler", "Scottsdale", "Tempe", "Gilbert", "Peoria"] },
    "AR" => { name: "Arkansas",             cities: ["Little Rock", "Fort Smith", "Fayetteville", "Springdale", "Jonesboro"] },
    "CA" => { name: "California",           cities: ["Los Angeles", "San Diego", "San Jose", "San Francisco", "Fresno", "Sacramento", "Long Beach", "Oakland", "Bakersfield", "Anaheim", "Santa Ana", "Riverside"] },
    "CO" => { name: "Colorado",             cities: ["Denver", "Colorado Springs", "Aurora", "Fort Collins", "Boulder", "Lakewood", "Thornton"] },
    "CT" => { name: "Connecticut",          cities: ["Bridgeport", "New Haven", "Hartford", "Stamford", "Waterbury", "Norwalk"] },
    "DE" => { name: "Delaware",             cities: ["Wilmington", "Dover", "Newark", "Middletown"] },
    "FL" => { name: "Florida",              cities: ["Jacksonville", "Miami", "Tampa", "Orlando", "St. Petersburg", "Hialeah", "Tallahassee", "Fort Lauderdale", "Cape Coral", "Pembroke Pines"] },
    "GA" => { name: "Georgia",              cities: ["Atlanta", "Columbus", "Augusta", "Macon", "Savannah", "Roswell", "Albany"] },
    "HI" => { name: "Hawaii",               cities: ["Honolulu", "Pearl City", "Hilo", "Kailua", "Waipahu"] },
    "ID" => { name: "Idaho",                cities: ["Boise", "Meridian", "Nampa", "Idaho Falls", "Pocatello"] },
    "IL" => { name: "Illinois",             cities: ["Chicago", "Aurora", "Joliet", "Rockford", "Springfield", "Elgin", "Peoria"] },
    "IN" => { name: "Indiana",              cities: ["Indianapolis", "Fort Wayne", "Evansville", "South Bend", "Carmel", "Fishers", "Hammond"] },
    "IA" => { name: "Iowa",                 cities: ["Des Moines", "Cedar Rapids", "Davenport", "Sioux City", "Iowa City"] },
    "KS" => { name: "Kansas",               cities: ["Wichita", "Overland Park", "Kansas City", "Topeka", "Olathe"] },
    "KY" => { name: "Kentucky",             cities: ["Louisville", "Lexington", "Bowling Green", "Owensboro", "Covington"] },
    "LA" => { name: "Louisiana",            cities: ["New Orleans", "Baton Rouge", "Shreveport", "Metairie", "Lafayette", "Lake Charles"] },
    "ME" => { name: "Maine",                cities: ["Portland", "Lewiston", "Bangor", "South Portland", "Auburn"] },
    "MD" => { name: "Maryland",             cities: ["Baltimore", "Frederick", "Rockville", "Gaithersburg", "Bowie", "Hagerstown"] },
    "MA" => { name: "Massachusetts",        cities: ["Boston", "Worcester", "Springfield", "Lowell", "Cambridge", "New Bedford", "Brockton"] },
    "MI" => { name: "Michigan",             cities: ["Detroit", "Grand Rapids", "Warren", "Sterling Heights", "Ann Arbor", "Lansing", "Flint"] },
    "MN" => { name: "Minnesota",            cities: ["Minneapolis", "Saint Paul", "Rochester", "Duluth", "Bloomington", "Brooklyn Park"] },
    "MS" => { name: "Mississippi",          cities: ["Jackson", "Gulfport", "Southaven", "Hattiesburg", "Biloxi", "Meridian"] },
    "MO" => { name: "Missouri",             cities: ["Kansas City", "Saint Louis", "Springfield", "Columbia", "Independence", "Lee's Summit"] },
    "MT" => { name: "Montana",              cities: ["Billings", "Missoula", "Great Falls", "Bozeman", "Butte", "Helena"] },
    "NE" => { name: "Nebraska",             cities: ["Omaha", "Lincoln", "Bellevue", "Grand Island", "Kearney"] },
    "NV" => { name: "Nevada",               cities: ["Las Vegas", "Henderson", "Reno", "North Las Vegas", "Sparks", "Carson City"] },
    "NH" => { name: "New Hampshire",        cities: ["Manchester", "Nashua", "Concord", "Derry", "Dover", "Rochester"] },
    "NJ" => { name: "New Jersey",           cities: ["Newark", "Jersey City", "Paterson", "Elizabeth", "Trenton", "Camden", "Clifton"] },
    "NM" => { name: "New Mexico",           cities: ["Albuquerque", "Las Cruces", "Rio Rancho", "Santa Fe", "Roswell", "Farmington"] },
    "NY" => { name: "New York",             cities: ["New York City", "Buffalo", "Rochester", "Yonkers", "Syracuse", "Albany", "New Rochelle"] },
    "NC" => { name: "North Carolina",       cities: ["Charlotte", "Raleigh", "Greensboro", "Durham", "Winston-Salem", "Fayetteville", "Cary"] },
    "ND" => { name: "North Dakota",         cities: ["Fargo", "Bismarck", "Grand Forks", "Minot", "West Fargo"] },
    "OH" => { name: "Ohio",                 cities: ["Columbus", "Cleveland", "Cincinnati", "Toledo", "Akron", "Dayton", "Parma"] },
    "OK" => { name: "Oklahoma",             cities: ["Oklahoma City", "Tulsa", "Norman", "Broken Arrow", "Lawton", "Edmond"] },
    "OR" => { name: "Oregon",               cities: ["Portland", "Salem", "Eugene", "Gresham", "Hillsboro", "Beaverton", "Bend"] },
    "PA" => { name: "Pennsylvania",         cities: ["Philadelphia", "Pittsburgh", "Allentown", "Erie", "Reading", "Scranton", "Bethlehem"] },
    "RI" => { name: "Rhode Island",         cities: ["Providence", "Cranston", "Warwick", "Pawtucket", "East Providence"] },
    "SC" => { name: "South Carolina",       cities: ["Columbia", "Charleston", "North Charleston", "Mount Pleasant", "Rock Hill", "Greenville"] },
    "SD" => { name: "South Dakota",         cities: ["Sioux Falls", "Rapid City", "Aberdeen", "Brookings", "Watertown"] },
    "TN" => { name: "Tennessee",            cities: ["Nashville", "Memphis", "Knoxville", "Chattanooga", "Clarksville", "Murfreesboro"] },
    "TX" => { name: "Texas",                cities: ["Houston", "San Antonio", "Dallas", "Austin", "Fort Worth", "El Paso", "Arlington", "Corpus Christi", "Plano", "Laredo", "Lubbock", "Garland"] },
    "UT" => { name: "Utah",                 cities: ["Salt Lake City", "West Valley City", "Provo", "West Jordan", "Orem", "Sandy", "St. George"] },
    "VT" => { name: "Vermont",              cities: ["Burlington", "South Burlington", "Rutland", "Barre", "Montpelier"] },
    "VA" => { name: "Virginia",             cities: ["Virginia Beach", "Norfolk", "Chesapeake", "Richmond", "Newport News", "Alexandria", "Hampton"] },
    "WA" => { name: "Washington",           cities: ["Seattle", "Spokane", "Tacoma", "Vancouver", "Bellevue", "Kent", "Everett"] },
    "WV" => { name: "West Virginia",        cities: ["Charleston", "Huntington", "Morgantown", "Parkersburg", "Wheeling"] },
    "WI" => { name: "Wisconsin",            cities: ["Milwaukee", "Madison", "Green Bay", "Kenosha", "Racine", "Appleton"] },
    "WY" => { name: "Wyoming",              cities: ["Cheyenne", "Casper", "Laramie", "Gillette", "Rock Springs"] },
    "DC" => { name: "Washington D.C.",      cities: ["Washington D.C."] }
  }.freeze

  def self.states_for(country)
    data = country == "MX" ? MEXICO_STATES : US_STATES
    data.map { |code, info| { code: code, name: info[:name] } }
        .sort_by { |s| s[:name] }
  end

  def self.cities_for(country, state_code)
    data = country == "MX" ? MEXICO_STATES : US_STATES
    data.dig(state_code, :cities) || []
  end

  def self.state_name(country, state_code)
    data = country == "MX" ? MEXICO_STATES : US_STATES
    data.dig(state_code, :name)
  end
end
