table 51523329 "Fleet Booking"
{

    fields
    {
        field(1;"Request No";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Employee No";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Vehicle Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Bus,"Mini-Bus",Van;
        }
        field(4;"Passengers Expected";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5;Purpose;Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6;Destination;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Date Required";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8;"Return Date";Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF CheckIfAlreadyBooked THEN
                  ERROR(Error002);
            end;
        }
        field(9;"Mileage Estimation";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Fuel Cost";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Vehicle Reg No";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Vehicle Capacity";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(13;"Booking Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = New,"Pending Approval",Approved,Cancelled;
        }
        field(14;"User ID";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(15;Department;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(16;Campus;Text[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE (Blocked=CONST(false),
                                                          "Global Dimension No."=CONST(1));
        }
        field(17;"No. Series";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(18;"Request Date";Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                CheckIfAlreadyBooked();
            end;
        }
        field(19;"Time Required";Time)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ValidateTime();
            end;
        }
        field(20;"Return Time";Time)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ValidateTime();
            end;
        }
        field(21;EmployeeIncharge;Text[30])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Request No")
        {
        }
        key(Key2;"Date Required")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        IF "Booking Status"<>"Booking Status"::New THEN
        ERROR('You cannot delete this request if its status is'+' '+FORMAT("Booking Status"));
    end;

    trigger OnInsert()
    begin

        //Check for pending transcation
        FleetBookingRec.RESET;
        FleetBookingRec.SETFILTER("User ID",USERID);
        FleetBookingRec.SETFILTER("Booking Status",'New');
        IF(FleetBookingRec.FIND('-')) THEN
        ERROR('Kindly complete the already initiated request.Thank you. ');


          //Generate Request No.
          // To add this on setup
            IF "Request No" = '' THEN BEGIN
             NoSeriesMgt.InitSeries('FLEETRQS',xRec."No. Series",0D,"Request No","No. Series");
            END;

          "Request Date":=WORKDATE;
          IF UserSetup.GET(USERID) THEN BEGIN
             IF UserSetup."Employee ID"='' THEN ERROR('User setup Incomplete. Contact Admin!');
                "Employee No":=UserSetup."Employee ID";
                 Department:=UserSetup."Shortcut Dimension 3 Code";
                "User ID":=USERID;

             END;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        FleetBookingRec: Record "Fleet Booking";
        UserSetup: Record "User Setup";
        Error001: Label '%1 cannot be earlier that %2';
        Error002: Label 'The vehicle is already booked.Please choose a different vehicle';

    procedure CheckIfAlreadyBooked(): Boolean
    var
        FleetBooking: Record "Fleet Booking";
    begin
        FleetBooking.RESET;
        FleetBooking.SETRANGE("Vehicle Reg No","Vehicle Reg No");
        FleetBooking.SETRANGE("Date Required","Date Required","Return Date");
        FleetBooking.SETFILTER("Booking Status",'%1|%2',"Booking Status"::"Pending Approval","Booking Status"::Approved);
        EXIT(FleetBooking.FINDFIRST);
    end;

    local procedure ValidateTime()
    begin
        IF "Date Required"="Return Date" THEN BEGIN
          IF "Return Time"<"Time Required" THEN
            ERROR(Error001,FIELDCAPTION("Return Time"),FIELDCAPTION("Time Required"));
        END;
    end;
}

