table 51523330 Fleets
{

    fields
    {
        field(1;"Fleet No";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Fleet Category";Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Bus,"Mini-Bus",Van,MotorCycle;
        }
        field(3;"Fleet Desc";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Fleet Capacity";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Fleet Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Available,Booked,Maintenance,Suspended;
        }
        field(6;"Add Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7;"User ID";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(8;"No. Series";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Fuel Rate Per Km";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Engine Capacity";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Fuel Price";Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Fleet No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        //Check for pending transcation
        //FleetRec.RESET;
        //FleetRec.SETFILTER("User ID",USERID);
        //IF(FleetRec.FIND('-')) THEN BEGIN
        //IF "Fleet Desc"<>'' THEN

          //Generate Request No.
          // To add this on setup
          //  IF "Fleet No" = '' THEN BEGIN
          //  NoSeriesMgt.InitSeries('FLEETRQS',xRec."No. Series",0D,"Request No","No. Series");
           // END;

        //"Add Date":=TODAY;

         // END;
    end;

    var
        FleetRec: Record Fleets;
        NoSeriesMgt: Codeunit NoSeriesManagement;
}

