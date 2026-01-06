

page 51523650 "Fleet Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Fleets;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Fleet No"; Rec."Fleet No")
                {
                }
                field("Fleet Desc"; Rec."Fleet Desc")
                {
                }
                field("Fleet Category"; Rec."Fleet Category")
                {
                }
                field("Fleet Capacity"; Rec."Fleet Capacity")
                {
                }
                field("Fleet Status"; Rec."Fleet Status")
                {
                }
                field("Fuel Rate Per Km"; Rec."Fuel Rate Per Km")
                {
                }
                field("Engine Capacity"; Rec."Engine Capacity")
                {
                }
                field("Fuel Price"; Rec."Fuel Price")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnDeleteRecord(): Boolean
    begin
        IF NOT (USERID IN ['KCAU\DEVELOPER','KCAU\NAVSERVICE','KCAU\KENGATOBU','KCAU\PORTAL']) THEN
          ERROR('Kindly note you are not allowed to make changes ');
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF NOT (USERID IN ['KCAU\DEVELOPER','KCAU\NAVSERVICE','KCAU\KENGATOBU','KCAU\PORTAL']) THEN
          ERROR('Kindly note you are not allowed to make changes ');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF NOT (USERID IN ['KCAU\DEVELOPER','KCAU\NAVSERVICE','KCAU\KENGATOBU','KCAU\PORTAL']) THEN
          ERROR('Kindly note you are not allowed to make changes ');
    end;
}

