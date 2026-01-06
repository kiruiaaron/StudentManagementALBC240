
page 51523185 "Over Staffed Positions"
{
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Company jobs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job ID"; Rec."Job ID")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                }
                field("No of Posts"; Rec."No of Posts")
                {
                }
                field("Occupied Position"; Rec."Occupied Position")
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

        REC.RESET;
        IF REC.FIND('-') THEN BEGIN
            REPEAT
                REC.CALCFIELDS("Occupied Position");
                // MESSAGE('%1',"Occupied Position");
                REC."Vacant Posistions" := REC."No of Posts" - REC."Occupied Position";
                REC.MODIFY;
            UNTIL REC.NEXT = 0;
        END;
        REC.RESET;
        REC.SETCURRENTKEY("Vacant Posistions");
        REC.SETFILTER("Vacant Posistions", '<%1', 0);
    end;
}

