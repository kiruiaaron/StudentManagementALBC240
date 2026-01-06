

page 51523628 "Fleet Booking Pending"
{
    CardPageID = "Fleet Booking Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Fleet Booking";
    SourceTableView = WHERE("Booking Status" = CONST("Pending Approval"));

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
                field("Booking Status"; Rec."Booking Status")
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
                RunPageLink = "Document No." = FIELD("Request No");

                trigger OnAction()
                begin
                    OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
                    OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
                    CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.FILTERGROUP(2);
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\FMWANGI']) THEN BEGIN
            Rec.SETFILTER("User ID", '=%1', USERID);
        END;
        Rec.FILTERGROUP(7);
    end;

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\FMWANGI']) THEN BEGIN
            Rec.SETFILTER("User ID", '=%1', USERID);
        END;
        Rec.FILTERGROUP(7);
    end;

    var
        FilterDataRec: FilterPageBuilder;
        FleetBookHeaderRec: Record "Fleet Booking";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
}

