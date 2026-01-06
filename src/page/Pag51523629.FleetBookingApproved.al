page 51523629 "Fleet Booking Approved"
{
    CardPageID = "Fleet Booking Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable =  "Fleet Booking";
    SourceTableView = WHERE("Booking Status"=CONST(Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Request No";Rec."Request No")
                {
                }
                field("Employee No";Rec."Employee No")
                {
                }
                field(Department;Rec.Department)
                {
                }
                field(Campus;Rec.Campus)
                {
                }
                field("Vehicle Type";Rec."Vehicle Type")
                {
                }
                field("Passengers Expected";Rec."Passengers Expected")
                {
                }
                field(Purpose;Rec.Purpose)
                {
                }
                field(Destination;Rec.Destination)
                {
                }
                field("Date Required";Rec."Date Required")
                {
                }
                field("Return Date";Rec."Return Date")
                {
                }
                field("Mileage Estimation";Rec."Mileage Estimation")
                {
                }
                field("Vehicle Reg No";Rec."Vehicle Reg No")
                {
                }
                field("Booking Status";Rec."Booking Status")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Approval Entries")
            {
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Approval Entries";
                RunPageLink = "Document No."=FIELD("Request No");

                trigger OnAction()
                begin
                    OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
                    OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
                    CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
                end;
            }
        }
        area(reporting)
        {
            action("Gate Pass Report")
            {
                Image = Report2;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETRANGE("Request No",Rec."Request No");
                    Rec.SETRANGE("Booking Status",2);
                    GatePass.SETTABLEVIEW(Rec);
                    GatePass.RUN;
                end;
            }
            action("All Vehicle Bookings")
            {
                Image = "Report";

                trigger OnAction()
                begin
                    IF(USERID <>'KCAU\KENGATOBU')THEN
                    BEGIN
                    Rec.RESET;
                    Rec.SETRANGE("Booking Status",1,2);
                    Rec.SETRANGE("User ID",USERID);
                    AllVehicleBookings.SETTABLEVIEW(Rec);
                    AllVehicleBookings.RUN;
                    END
                    ELSE BEGIN

                    Rec.RESET;
                    Rec.SETRANGE("Booking Status",1,2);
                    AllVehicleBookings.SETTABLEVIEW(Rec);
                    AllVehicleBookings.RUN;

                    END;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.SETCURRENTKEY("Date Required");
        Rec.SETASCENDING("Date Required", FALSE);

        Rec.FILTERGROUP(2);
        IF NOT (USERID IN ['KCAU\DEVELOPER','KCAU\NAVSERVICE','KCAU\KENGATOBU','KCAU\KEZIAH','KCAU\FMWANGI','KCAU\JWABOLA','KCAU\MMAKASA','KCAU\PMUNGAI']) THEN BEGIN
        Rec.SETFILTER("User ID",'=%1',USERID);
        END;
        Rec.FILTERGROUP(7);
    end;

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        IF NOT (USERID IN ['KCAU\DEVELOPER','KCAU\NAVSERVICE','KCAU\KENGATOBU','KCAU\KEZIAH','KCAU\FMWANGI','KCAU\JWABOLA','KCAU\MMAKASA','KCAU\PMUNGAI']) THEN BEGIN
        Rec.SETFILTER("User ID",'=%1',USERID);
        END;;
        Rec.FILTERGROUP(7);
    end;

    var
        FleetBookHeaderRec: Record "Fleet Booking";
        FilterDataRec: FilterPageBuilder;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        ApprovalEntries: Page "Approval Entries";
        DocumentType: Option;
        GatePass: Report "Fleet Booking";
        AllVehicleBookings: Report "Fleet Booking Per Vehicle";
}

