page 51523190 "HR Employees Dependants"
{
    Caption = 'Employee Dependants';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Kin";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Relationship; Rec.Relationship)
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Other Names"; Rec."Other Names")
                {
                }
                field("ID No/Passport No"; Rec."ID No/Passport No")
                {
                }
                field(Occupation; Rec.Occupation)
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Office Tel No"; Rec."Office Tel No")
                {
                }
                field("Home Tel No"; Rec."Home Tel No")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Next of Kin")
            {
                Caption = '&Next of Kin';
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    RunObject = Page 5222;
                    RunPageLink = "Table Name" = CONST("Employee Relative"),
                                  "No."=FIELD("Employee Code");
                }
            }
        }
    }

    var
        D: Date;
}

