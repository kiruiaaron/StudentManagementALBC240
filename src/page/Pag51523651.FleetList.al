

page 51523651 "Fleet List"
{
    CardPageID = "Fleet Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    ShowFilter = false;
    SourceTable = Fleets;

    layout
    {
        area(content)
        {
            repeater(Group)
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
                field("Fuel Rate Per Km"; Rec."Fuel Rate Per Km")
                {
                }
                field("Engine Capacity"; Rec."Engine Capacity")
                {
                }
                field("Fuel Price"; Rec."Fuel Price")
                {
                }
                field("Fleet Status"; Rec."Fleet Status")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("All Vehicle Bookings")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.EDITABLE(FALSE);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\PORTAL']) THEN
            ERROR('Kindly note you are not allowed to make changes ');
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\PORTAL']) THEN
            ERROR('Kindly note you are not allowed to make changes ');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\PORTAL']) THEN
            ERROR('Kindly note you are not allowed to make changes ');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\PORTAL']) THEN
            ERROR('Kindly note you are not allowed to make changes ');
    end;

    trigger OnOpenPage()
    begin
        CurrPage.EDITABLE(FALSE);
    end;

    var
        Allbookings: Report "Fleet Booking Per Vehicle";
}

