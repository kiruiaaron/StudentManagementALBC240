page 51523184 "Vacant Positions"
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

        Rec.RESET;
        IF Rec.FIND('-') THEN BEGIN
            REPEAT
                Rec.CALCFIELDS("Occupied Position");
                // MESSAGE('%1',"Occupied Position");
                Rec."Vacant Posistions" := REC."No of Posts" - Rec."Occupied Position";
                Rec.MODIFY;
            UNTIL Rec.NEXT = 0;
        END;
        REC.RESET;
        REC.SETCURRENTKEY("Vacant Posistions");
        REC.SETFILTER("Vacant Posistions", '>%1', 0);
    end;
}

