Class Debug.Person Extends %RegisteredObject
{

/// Person Name
Property Name As %String;

/// Person Age
Property Age As %Integer;

/// Get Person Info
ClassMethod GetInfo(
	name As %String,
	age As %Integer) As %String
{
    Return "Name: "_name_", Age: "_age
}

}
