page 51523461 "Graduation Temp Page"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Graduation Temp Table";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Selected; Rec.Selected)
                {
                }
                field("Student No."; Rec."Student No.")
                {
                }
                field("Prog Code"; Rec."Prog Code")
                {
                }
                field(Year; Rec.Year)
                {
                }
                field(Updated; Rec.Updated)
                {
                }
                field("Update Date"; Rec."Update Date")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Function)
            {
                Caption = 'Function';
                action("Import Data")
                {
                    Caption = 'Import Data';
                    //todo RunObject = XMLport 51523021;
                }
                action("Update Course Reg Line")
                {
                    Caption = 'Update Course Reg Line';
                    RunObject = Codeunit  "Graduation Temp Fn";
                }
            }
        }
    }
}

