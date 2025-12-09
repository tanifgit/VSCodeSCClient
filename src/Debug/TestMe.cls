Class Debug.TestMe Extends %RegisteredObject
{

/// Test Debug
ClassMethod MethodName() As %Status
{
    set a=1
    set b("hello")="world"
    set b(1)="one"
    set b(2)="two"
    set b(3)="three"
    set b(1,1)="more"

    set list = $LISTBUILD("apple","banana","cherry")

    set person = ##class(Debug.Person).%New()
    set person.Name = "John Doe"
    set person.Age = 30

   
    
    set c=3
}

}
