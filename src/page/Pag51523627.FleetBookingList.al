

page 51523627 "Fleet Booking List"
{
    CardPageID = "Fleet Booking Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    ShowFilter = true;
    SourceTable = "Fleet Booking";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Request No"; Rec."Request No")
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field(Department; Rec.Department)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Vehicle Type"; Rec."Vehicle Type")
                {
                }
                field("Passengers Expected"; Rec."Passengers Expected")
                {
                }
                field(Purpose; Rec.Purpose)
                {
                }
                field(Destination; Rec.Destination)
                {
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Return Date"; Rec."Return Date")
                {
                }
                field("Mileage Estimation"; Rec."Mileage Estimation")
                {
                }
                field("Vehicle Reg No"; Rec."Vehicle Reg No")
                {
                }
                field("Vehicle Capacity"; Rec."Vehicle Capacity")
                {
                }
                field("Booking Status"; Rec."Booking Status")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        IF Rec."Booking Status" <> Rec."Booking Status"::New THEN BEGIN
            IF CurrPage.EDITABLE THEN
                CurrPage.EDITABLE(FALSE);

            //CurrPage.InsertAllowed
            //CurrPage.ModifyAllowed
            //CurrPage.DeleteAllowed

        END;
    end;

    trigger OnAfterGetRecord()
    begin

        FilterDataRec.ADDRECORD('FLTRFQ TABLE', FleetBookHeaderRec);
        FilterDataRec.ADDFIELD('FLTRFQ TABLE', FleetBookHeaderRec."User ID", USERID);
        FilterDataRec.PAGECAPTION := 'FLTRFQ Filter';
        Rec.SETVIEW(FilterDataRec.GETVIEW('FLTRFQ TABLE'));
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF Rec."Booking Status" <> Rec."Booking Status"::New THEN ERROR('You can only edit a new booking !');
    end;

    trigger OnOpenPage()
    begin
        IF REC."Booking Status" <> rec."Booking Status"::New THEN BEGIN
            IF CurrPage.EDITABLE THEN
                CurrPage.EDITABLE(FALSE);
        END;

        FilterDataRec.ADDRECORD('FLTRFQ TABLE', FleetBookHeaderRec);
        FilterDataRec.ADDFIELD('FLTRFQ TABLE', FleetBookHeaderRec."Booking Status", 'New');
        FilterDataRec.PAGECAPTION := 'FLTRFQ Filter';
        //FilterDataRec.RUNMODAL;
        Rec.SETVIEW(FilterDataRec.GETVIEW('FLTRFQ TABLE'));
    end;

    var
        FilterDataRec: FilterPageBuilder;
        FleetBookHeaderRec: Record "Fleet Booking";
}

