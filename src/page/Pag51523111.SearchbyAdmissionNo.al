
page 51523111 "Search by Admission No."
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Course Registration";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Admission No."; Rec."Admission No.")
                {
                }
                field("Student No."; Rec."Student No.")
                {
                }
                // field(Names; Rec.Names)
                // {
                // }//TODO
                field(Semester; Rec.Semester)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Register for"; Rec."Register for")
                {
                }
                field("Registration Date"; Rec."Registration Date")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin

        IF Cust.GET(Rec."Student No.") THEN
            Names := Cust.Name;
    end;

    var
        Names: Text[150];
        Cust: Record Customer;
}

