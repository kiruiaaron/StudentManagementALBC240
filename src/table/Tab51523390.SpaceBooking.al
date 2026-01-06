table 51523390 "Space Booking"
{

    fields
    {
        field(1;"No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN
                  "No. Series" := '';
            end;
        }
        field(2;Description;Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3;Capacity;Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4;"Department Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(5;"Requested By";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6;"Requested Date";Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7;"Requested Time";Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8;"Booking Start Date";Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TESTFIELD("Campus Code");
                TESTFIELD("Space Code");

                IF "Booking Start Date"<TODAY THEN
                  ERROR(Error001);
                "Booking End Date":="Booking Start Date";
                VALIDATE("Booking End Date");

                "Booking Start Time":=0T;
                "Booking End Time":=0T;
                "Next Available Time":=0T;
            end;
        }
        field(9;"Booking Start Time";Time)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TESTFIELD("Campus Code");
                TESTFIELD("Space Code");
                TESTFIELD("Booking Start Date");
                IF ("Booking Start Date"=TODAY) AND ("Booking End Date"=TODAY) THEN BEGIN
                  IF "Booking Start Time"<TIME THEN
                    ERROR(Error002);
                END;

                "Booking End Time":="Booking Start Time"+("No. of Hours"*3600000);
                VALIDATE("Booking End Time");
                CheckBookingOverlap;
            end;
        }
        field(10;"Space Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Space WHERE ("Campus Code"=FIELD("Campus Code"),
                                         Active=FILTER(true));

            trigger OnValidate()
            begin
                TESTFIELD("Campus Code");

                Space.GET("Space Code");
                "Space Name":=Space.Name;
                Capacity:=Space.Capacity;
            end;
        }
        field(11;"Space Name";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(13;"No. Series";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(14;Status;Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(15;"Next Available Time";Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16;"No. of Attendees";Integer)
        {
            BlankZero = true;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "No. of Attendees">Capacity THEN
                  ERROR(Error004,FIELDCAPTION("No. of Attendees"));
            end;
        }
        field(17;"Prefereed Layout";Code[20])
        {
            DataClassification = ToBeClassified;
           //todo TableRelation = "Space Layout";
        }
        field(18;"No. of Hours";Integer)
        {
            BlankZero = true;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TESTFIELD("Campus Code");
                TESTFIELD("Space Code");
                TESTFIELD("Booking Start Date");
                TESTFIELD("Booking End Date");
                TESTFIELD("Booking Start Time");

                "Booking End Time":="Booking Start Time"+("No. of Hours"*3600000);
                VALIDATE("Booking End Time");
            end;
        }
        field(19;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Table ID"=CONST(51523390),
                                                        "Document No."=FIELD("No."),
                                                        Status=FILTER('Open|Created')));
            Caption = 'Pending Approvals';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20;"Booking End Date";Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TESTFIELD("Booking Start Date");
                IF "Booking Start Date">  "Booking End Date" THEN
                  ERROR(Error005,FIELDCAPTION("Booking Start Date"),FIELDCAPTION("Booking End Date"));

                "No of Days Booked":=("Booking End Date"-"Booking Start Date")+1;
                "Booking Start Time":=0T;
                "Booking End Time":=0T;
                "Next Available Time":=0T;
            end;
        }
        field(21;"Booking End Time";Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                TESTFIELD("Booking Start Date");
                //TESTFIELD("No. of Hours");
                CheckBookingOverlap;
              //todo  SpaceBookingSetup.GET;
               //todo "Next Available Time":="Booking End Time"+(SpaceBookingSetup."Space Allowance Time (hrs)"*3600000);
            end;
        }
        field(22;"No of Days Booked";Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"No.")
        {
        }
        key(Key2;"Booking Start Date")
        {
        }
        key(Key3;"Booking Start Time")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
     //todo   SpaceBookingSetup.GET;
        UserSetup.GET(USERID);

        IF "No." = '' THEN
          //todo  NoSeriesManagement.InitSeries(SpaceBookingSetup."Space Booking Nos.", xRec."No. Series", TODAY, "No.", "No. Series");

        "Requested By" := USERID;
        "Requested Date" := TODAY;
        "Requested Time" := TIME;
        "Department Code":=UserSetup."Shortcut Dimension 3 Code";
       //todo "Campus Code":=SpaceBookingSetup."Default Campus Code";
    end;

    var
       //todo SpaceBookingSetup: Record "51523392";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        Space: Record "51523391";
        UserSetup: Record "User Setup";
        Error001: Label 'Booking Date cannot be a historical date';
        Error002: Label 'Booking Time cannot be a historical time';
        Error003: Label 'Space %1 is already booked from %2 to %3,between %4 and %5.Please choose a different date/time';
        Error004: Label '%1 have exceeded the maximum capacity allowed for this space';
        Error005: Label '%1 cannot be greater than %2';
        Error006: Label 'Space already taken at this date.Please choose a different date';

    procedure CheckBookingOverlap()
    var
        SpaceBooking: Record "51523390";
    begin
        TESTFIELD("Booking Start Date");
        TESTFIELD("Booking End Date");
        TESTFIELD("Booking Start Date");
        TESTFIELD("Booking End Time");

        SpaceBooking.RESET;
        SpaceBooking.SETRANGE("Space Code", "Space Code");
        SpaceBooking.SETFILTER("Booking Start Date", '<=%1', "Booking End Date");
        SpaceBooking.SETFILTER("Booking End Date", '>=%1', "Booking Start Date");
        SpaceBooking.SETFILTER("Booking Start Time", '<%1', "Booking End Time");
        SpaceBooking.SETFILTER("Booking End Time", '>%1', "Booking Start Time");
        SpaceBooking.SETFILTER(Status,'%1|%2', SpaceBooking.Status::"Pending Approval",SpaceBooking.Status::Approved);
        IF SpaceBooking.FINDFIRST THEN
          ERROR(STRSUBSTNO(Error003,"Space Code", SpaceBooking."Booking Start Date",SpaceBooking."Booking End Date",SpaceBooking."Booking Start Time", SpaceBooking."Booking End Time"));
    end;
}

