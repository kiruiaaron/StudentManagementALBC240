
page 51523310 "Employee Qualification"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = 5203;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                }
                field("Qualification Code"; Rec."Qualification Code")
                {
                }
                field("From Date"; Rec."From Date")
                {
                }
                field("To Date"; Rec."To Date")
                {
                }
                // field("Graduation Date";Rec."Grad. Date")
                // {
                // }//todo
                field(Type; Rec.Type)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Institution/Company";Rec."Institution/Company")
                {
                }
                field(Cost; Rec.Cost)
                {
                }
                field("Course Grade";Rec."Course Grade")
                {
                }
                field("Employee Status";Rec."Employee Status")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
                field("Expiration Date";Rec."Expiration Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

