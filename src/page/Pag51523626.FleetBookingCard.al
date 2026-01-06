page 51523626 "Fleet Booking Card"
{
    DeleteAllowed = false;
    SourceTable =  "Fleet Booking";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Request No";Rec."Request No")
                {
                    Editable = false;
                }
                field("Employee No";Rec."Employee No")
                {
                    Editable = false;
                }
                field("User ID";Rec."User ID")
                {
                    Editable = false;
                }
                field(Department;rEC.Department)
                {
                    Editable = false;
                }
                field(Campus;Rec.Campus)
                {
                }
                field("Request Date";Rec."Request Date")
                {
                    Editable = RequestDateEdit;

                    trigger OnValidate()
                    begin
                        IF Rec."Booking Status"=Rec."Booking Status"::New THEN
                          BEGIN
                          RequestDateEdit:=TRUE;
                        Rec."Request Date":=WORKDATE;
                        RequestDateEdit:=FALSE;
                        END;
                        CurrPage.UPDATE;
                    end;
                }
                field("Booking Status";Rec."Booking Status")
                {
                    Editable = false;
                }
                field("Employee In-Charge";Rec.EmployeeIncharge)
                {
                }
            }
            group("Booking Details")
            {
                field("Vehicle Type";Rec."Vehicle Type")
                {

                    trigger OnValidate()
                    begin

                        FleetsRec.RESET;
                          FleetsRec.SETRANGE("Fleet No",Rec."Vehicle Reg No");
                          IF(FleetsRec.FIND('-')) THEN
                           BEGIN
                          Rec."Passengers Expected":=0;
                          Rec."Vehicle Capacity":=0;
                           Rec."Fuel Cost":=0;
                           Rec."Mileage Estimation":=1
                                //FleetBookingRec.MODIFY;

                           END;
                        CurrPage.UPDATE;
                    end;
                }
                field("Vehicle Reg No";Rec."Vehicle Reg No")
                {
                    TableRelation = Fleets."Fleet Desc" WHERE ("Fleet Category"=FIELD("Vehicle Type"),
                                                               "Fleet Status"=CONST(Available));

                    trigger OnValidate()
                    begin
                        CheckPendingFleetBookedAvailability();
                        CheckApprovedFleetAvailability();
                        FleetsRec.RESET;
                          FleetsRec.SETRANGE("Fleet No",Rec."Vehicle Reg No");
                          IF(FleetsRec.FIND('-')) THEN
                           BEGIN
                          Rec."Passengers Expected":=FleetsRec."Fleet Capacity";
                          Rec."Vehicle Capacity":=FleetsRec."Fleet Capacity";
                           END;
                        CurrPage.UPDATE;
                    end;
                }
                field("Vehicle Capacity";Rec."Vehicle Capacity")
                {
                    Editable = false;
                }
                field("Passengers Expected";Rec."Passengers Expected")
                {
                    Editable = true;

                    trigger OnControlAddIn(Index: Integer; Data: Text)
                    begin
                        // Approved booking
                    end;

                    trigger OnValidate()
                    begin
                        IF(Rec."Vehicle Capacity"<(Rec."Passengers Expected"-1)) THEN BEGIN ERROR('Passengers cannot be more than the vehicle capacity')END;
                    end;
                }
                field(Purpose;Rec.Purpose)
                {
                    NotBlank = true;
                }
                field(Destination;Rec.Destination)
                {
                    NotBlank = true;
                }
                field("Date Required";Rec."Date Required")
                {
                    NotBlank = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin

                        IF (Rec."Date Required"< WORKDATE) THEN ERROR('You can not use a earlier date as date required');
                    end;
                }
                field("Time Required";Rec."Time Required")
                {
                    Caption = 'Time Required';
                    ShowMandatory = true;
                }
                field("Return Date";Rec."Return Date")
                {
                    Caption = 'Return Date';
                    NotBlank = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        IF  (Rec."Return Date"< WORKDATE) THEN ERROR('You can not use a earlier date as return date');
                    end;
                }
                field("Return Time";Rec."Return Time")
                {
                    Caption = 'Return Time';
                    ShowMandatory = true;
                }
                field("Mileage Estimation";Rec."Mileage Estimation")
                {
                    NotBlank = true;

                    trigger OnValidate()
                    begin

                         //Check if date/time is filled
                        IF Rec."Date Required" = 0D THEN
                                    ERROR('Date required must be filled');
                        IF Rec."Time Required" = 0T THEN
                                    ERROR('Required time must be filled');
                        IF Rec."Return Date" = 0D THEN
                                    ERROR('Return Date must be filled');
                        IF Rec."Return Time" = 0T THEN
                                    ERROR('Return time must be filled');

                        IF(Rec.Purpose='') THEN ERROR('Purpose missing');
                         IF(Rec.Destination='') THEN ERROR('Destination missing');
                        IF(Rec.Campus='') THEN ERROR('Campus missing');

                        CheckPendingFleetBookedAvailability();
                        CheckApprovedFleetAvailability();
                        FleetsRec.RESET;
                          FleetsRec.SETRANGE("Fleet No",Rec."Vehicle Reg No");
                          IF(FleetsRec.FIND('-')) THEN
                           BEGIN
                          IF(Rec."Mileage Estimation"<10) THEN ERROR('Mileage Estimation cannot be less 10KM');

                           Rec."Fuel Cost":=FleetsRec."Fuel Rate Per Km"*FleetsRec."Fuel Price"*Rec."Mileage Estimation";
                                //FleetBookingRec.MODIFY;

                           END;
                        CurrPage.UPDATE;
                    end;
                }
                field("Fuel Cost";Rec."Fuel Cost")
                {
                    Editable = false;
                    NotBlank = true;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("  ")
            {
                action("File Attachment")
                {
                    Caption = 'File Attachment';
                    Image = Documents;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 51523637;
                    RunPageLink = "Document No."=FIELD("Request No");
                }
                action(Comment)
                {
                    Image = Comment;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
                action("Vehicle Manifest")
                {
                    Image = Allocations;
                    Promoted = true;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        //Page Vehicle Manifest
                        //MESSAGE(Rec."Request No");
                        Rec.RESET;
                        Rec.SETRANGE(Rec."Request No",Rec."Request No");
                        //VehicleManifest.SetFleetNo(Rec."Request No");
                        VehicleManifest.SetFleetNo(Rec);
                        VehicleManifest.RUN;
                        IF Rec."Request No" <> '' THEN
                          BEGIN

                            END ELSE
                            ERROR('Please select your Campus and Ensure request date is filled');
                            IF Rec.EmployeeIncharge <> '' THEN
                          BEGIN

                            END ELSE
                            ERROR('Employee Name Missing');
                    end;
                }
            }
            group(" ")
            {
                action("Approval Entries")
                {
                    Caption = 'Approval Request Entries';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;
                   //todo RunObject = Page "Approval Request Entries";
                   //todo RunPageLink = "Document No."=FIELD("Request No");
                    Visible = false;

                    trigger OnAction()
                    begin
                        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
                        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
                        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
                    end;
                }
                action("Send Approval Request")
                {
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin

                        IF(Rec."Vehicle Capacity"=0) THEN ERROR('Vehicle Registration No. missing');
                        IF(Rec."Mileage Estimation"=1) THEN ERROR('Minimum allowable mileage is 10KM');
                        IF(Rec."Mileage Estimation"<10) THEN ERROR('Minimum allowable mileage is 10KM');
                        IF(Rec.Purpose='') THEN ERROR('Missing purpose details ');
                        IF(Rec.Destination='') THEN ERROR('Missing destination details');
                        VehicleManifestRec.RESET;
                        VehicleManifestRec.SETRANGE(FleetNo,Rec."Request No");
                        IF VehicleManifestRec.FIND('-') THEN BEGIN
                          passengers:=VehicleManifestRec.COUNT
                        END;
                        IF (passengers<2) THEN ERROR('Vehicle manifest not filled');
                        CheckPendingFleetBookedAvailability();
                        IF Rec.CheckIfAlreadyBooked THEN
                          ERROR(Error001);

                      //todo  IF ApprovalsMgmt.CheckFleetApprovalsWorkflowEnabled(Rec) THEN
                      //todo   ApprovalsMgmt.OnSendFleetForApproval(Rec);
                    end;
                }
                action("Cancel Approval Request")
                {
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                       //todo  ApprovalsMgmt.OnCancelFleetApprovalRequest(Rec);
                    end;
                }
                action("Delegate Approval Request")
                {
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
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
                    GatePass.SETTABLEVIEW(Rec);
                    GatePass.RUN;
                end;
            }
            action("Vehicle Availability Report")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETRANGE("Vehicle Reg No",Rec."Vehicle Reg No");
                    Rec.SETRANGE("Booking Status",1,2);
                    AllBookings.SETTABLEVIEW(Rec);
                    AllBookings.RUN;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin

        IF Rec."Booking Status"<>Rec."Booking Status"::New THEN
          BEGIN
        IF CurrPage.EDITABLE THEN
          CurrPage.EDITABLE(FALSE);
           END;
    end;

    trigger OnModifyRecord(): Boolean
    begin

        IF Rec."Booking Status"<>Rec."Booking Status"::New THEN ERROR('Not Allowed to modify while status is'+FORMAT(Rec."Booking Status"));
        //IF("Vehicle Capacity"=0) THEN ERROR('Vehicle Registration No. missing');
        //IF("Mileage Estimation"=1) THEN ERROR('Minimum allowable mileage is 10KM');
        //IF("Mileage Estimation"<10) THEN ERROR('Minimum allowable mileage is 10KM');
        //IF "Booking Status"="Booking Status"::New THEN
         // BEGIN
        //FleetBookingRec."Request Date":=WorkDate;
        //FleetBookingRec.MODIFY;
        //END;
    end;

    trigger OnOpenPage()
    begin
        IF rEC."Booking Status"=rEC."Booking Status"::New THEN
          BEGIN
          RequestDateEdit:=TRUE;
        Rec."Request Date":=WORKDATE;
        END;
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        FleetBookingRec: Record "Fleet Booking";
        FleetsRec: Record Fleets;
        nodate: Integer;
        GatePass: Report "Fleet Booking";
        FromDate: DateTime;
        ToDate: DateTime;
        FromDateO: DateTime;
        ToDateO: DateTime;
        AllBookings: Report "Fleet Booking Per Vehicle";
        FleetRequestno: Text;
        RequestDateEdit: Boolean;
        Error001: Label 'The vehicle is already booked.Please choose a different vehicle.';
        VehicleManifest: Page "Vehicle Manifest";
        passengers: Integer;
        VehicleManifestRec: Record "Vehicle Manifest";

    local procedure CheckApprovedFleetAvailability()
    begin

        FleetBookingRec.RESET;
        FleetBookingRec.SETRANGE(FleetBookingRec."Date Required",Rec."Date Required");
        FleetBookingRec.SETRANGE(FleetBookingRec."Vehicle Reg No",Rec."Vehicle Reg No");
        FleetBookingRec.SETRANGE(FleetBookingRec."Booking Status",2);
        IF FleetBookingRec.FINDSET THEN
          REPEAT

            IF(Rec."Time Required" < FleetBookingRec."Return Time")
              THEN BEGIN

                 IF(FleetBookingRec."Time Required" > Rec."Return Time")
              THEN BEGIN
                IF Rec."Date Required" = 0D THEN
                    ERROR('Date required must be filled');

                   Rec."Return Date" := 0D ;
                   Rec."Date Required":=0D;

                 MESSAGE('Vehicle available for booking. Ensure you have iniated the approval to temporary hold this vehicle');

                END ELSE BEGIN
                   Rec."Return Date" := 0D ;
                   Rec."Date Required":=0D;

                ERROR('This vehicle has been booked and approved. Kindly confirm your details or book a different vehicle');
                END

                 END
            ELSE BEGIN
               //MESSAGE('Confirm vehicle available');
              END


         UNTIL FleetBookingRec.NEXT=0
    end;

    local procedure CheckPendingFleetBookedAvailability()
    begin

          IF (Rec."Return Date" < Rec."Date Required") OR
             ((Rec."Return Date" = Rec."Date Required") AND (Rec."Return Time" <= Rec."Time Required")) THEN
                ERROR('Return date/time must be after required date/time.');

        FleetBookingRec.RESET;
        FleetBookingRec.SETRANGE(FleetBookingRec."Vehicle Reg No",Rec."Vehicle Reg No");
        FleetBookingRec.SETFILTER(FleetBookingRec."Booking Status",'%1|%2', 1, 2); // 1 = Pending, 2 = Approved
        IF FleetBookingRec.FINDSET THEN

          FromDate:=CREATEDATETIME(Rec."Date Required",Rec."Time Required");
          ToDate:=CREATEDATETIME(Rec."Return Date",Rec."Return Time");

           REPEAT

          FromDateO:=CREATEDATETIME(FleetBookingRec."Date Required",FleetBookingRec."Time Required");
          ToDateO:=CREATEDATETIME(FleetBookingRec."Return Date",FleetBookingRec."Return Time");
          IF (FromDate < ToDateO) AND (ToDate > FromDateO) THEN BEGIN
                        CASE FleetBookingRec."Booking Status" OF
                            1: ERROR('This vehicle is temporarily held awaiting approval for period from %1 to %2. Kindly book a different vehicle.', FromDateO, ToDateO);
                            2: ERROR('This vehicle is already booked for period from %1 to %2. Kindly book a different vehicle.', FromDateO, ToDateO);
                        END;
                    END;

         UNTIL FleetBookingRec.NEXT=0
    end;
}

