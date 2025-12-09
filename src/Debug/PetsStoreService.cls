Class Debug.PetsStoreService Extends %CSP.REST
{

XData UrlMap [ XMLNamespace = "http://www.intersystems.com/urlmap" ]
{
<Routes>
    <Route Url="/" Method="GET" Call="AllPets" Cors="true"/>
</Routes>
}

ClassMethod AllPets() As %Status
{
    Set response = {}
    
    Set pet1 = {}
    Set pet1.id = 1
    Set pet1.name = "Fido"
    Set pet1.type = "Dog"
    
    Set pet2 = {}
    Set pet2.id = 2
    Set pet2.name = "Whiskers"
    Set pet2.type = "Cat"
    
    Set response.pets = []
    Do response.pets.%Push(pet1)
    Do response.pets.%Push(pet2)
    
    
    Do ##class(%REST.Impl).%SetContentType("application/json")
    Do ##class(%REST.Impl).%SetStatusCode(..#HTTP200OK)
    Do response.%ToJSON()
    
    Quit $$$OK
}

}
