page 51523380 "Departmental Objectives"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Departmental Objectives";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Period; Rec.Period)
                {
                }
                field("Deparmtent Code"; Rec."Deparmtent Code")
                {
                }
                field(Objective; Rec.Objective)
                {
                }
                field(Weight; Rec.Weight)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        // //SETRANGE(Userid,USERID);
        //IF UserSetup.GET(USERID) THEN
        //   IF UserSetup.GET(USERID) THEN
        //     //IF UserSetup."Shortcut Dimension 3 Code"<>'' THEN
        //     SETFILTER("Shortcut Dimension 3 Code",UserSetup."Shortcut Dimension 3 Code");
        // // IF UserSetup."Campus Code"<>'' THEN
        //
        // SETFILTER("Global Dimension 1 Code",UserSetup."Campus Code");
    end;

    var
        UserSetup: Record "User Setup";
}

