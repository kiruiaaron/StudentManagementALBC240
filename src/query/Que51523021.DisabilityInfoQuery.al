query 51523021 DisabilityInfoQuery
{
    Caption = 'DisabilityInfoQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Disability_Information;"Disability Information")
        {
            column("Code"; "Code")
            {
            }
            column(Are_you_living_with_Disability;"Are you living with Disability")
            {
            }
            column(Nature_of_disability;"Nature of disability")
            {
            }
            column(NC_for_person_disabilty;"NC for person disabilty")
            {
            }
            column(Membership_No;"Membership No.")
            {
            }
            column(Description; Description)
            {
            }
            column(No; "No.")
            {
            }
            column("Type"; "Type")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
