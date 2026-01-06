table 51523289 "Training Needs"
{

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = false;
        }
        field(2;"Training Description";Text[200])
        {
            Caption = 'Training Description';
        }
        field(3;"Start Date";Date)
        {
        }
        field(4;"End Date";Date)
        {
        }
        field(5;"Duration Units";Option)
        {
            OptionMembers = Hours,Days,Weeks,Months,Years;
        }
        field(6;"Training Duration";DateFormula)
        {

            trigger OnValidate()
            begin
                IF "Start Date"<>0D THEN
                  "End Date":=CALCDATE("Training Duration","Start Date");
            end;
        }
        field(7;"Cost Of Training";Decimal)
        {

            trigger OnValidate()
            begin
                IF Posted THEN BEGIN
                IF "Training Duration" <> xRec."Training Duration" THEN BEGIN
                MESSAGE('%1','You cannot change the costs after posting');
                "Training Duration" := xRec."Training Duration";
                END
                END
            end;
        }
        field(8;Location;Text[100])
        {
        }
        field(9;"Training Qualification";Code[30])
        {
            NotBlank = true;
            TableRelation = Qualification.Code;
        }
        field(10;"Re-Assessment Date";Date)
        {
        }
        field(11;Source;Code[50])
        {
        }
        field(12;"Training Need Source";Option)
        {
            OptionCaption = ' ,Appraisal,Succesion,Training,Self,Employee Skill Plan,Other';
            OptionMembers = " ",Appraisal,Succesion,Training,Self,"Employee Skill Plan",Other;
        }
        field(13;Provider;Code[20])
        {
            Caption = 'Trainer';
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                IF VendorRec.GET(Provider) THEN
                  "Provider Name":=VendorRec.Name;

            end;
        }
        field(14;Post;Boolean)
        {
        }
        field(15;Posted;Boolean)
        {
            Editable = true;
        }
        field(16;"Department Code";Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));

            trigger OnValidate()
            begin
                DimensionRec.RESET;
                DimensionRec.SETRANGE(Code,"Department Code");
                IF DimensionRec.FINDFIRST THEN
                  "Department Name":=DimensionRec.Name;
            end;
        }
        field(17;"No. Series";Code[30])
        {
            TableRelation = "No. Series";
        }
        field(18;"Department Name";Text[50])
        {
        }
        field(19;"Start Time";Time)
        {
            DataClassification = ToBeClassified;
        }
        field(20;"End Time";Time)
        {
            DataClassification = ToBeClassified;
        }
        field(21;"Provider Name";Text[100])
        {
            Caption = 'Trainer Name';
            DataClassification = ToBeClassified;
        }
        field(22;Status;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,New,Submitted,Closed';
            OptionMembers = " ",New,Submitted,Closed;
        }
        field(23;"Closed Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(24;"Closed By";Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";
        }
        field(25;"Current Highest Qualification";Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(26;"Other Cost";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(27;"Employee No.";Code[10])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            NotBlank = false;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF EmpRec.GET("Employee No.") THEN BEGIN
                //"Employee Name":=EmpRec."First Name" +' '+ EmpRec."Middle Name" + ' ' +EmpRec."Last Name";
                "Global Dimension 1 Code":=EmpRec.Campus;
                END;
            end;
        }
        field(28;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));

            trigger OnValidate()
            begin
                // DimVal.RESET;
                // DimVal.SETRANGE(DimVal."Global Dimension No.",1);
                // DimVal.SETRANGE(DimVal.Code,"Global Dimension 1 Code");
                // IF DimVal.FIND('-') THEN
                //    "Function Name":=DimVal.Name;
                //
                // UpdateHeaderToLine;
            end;
        }
        field(29;"Shortcut Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));

            trigger OnValidate()
            begin
                // DimVal.RESET;
                // DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                // DimVal.SETRANGE(DimVal.Code,"Shortcut Dimension 2 Code");
                // IF DimVal.FIND('-') THEN
                //    "Budget Center Name":=DimVal.Name;
                //
                // UpdateHeaderToLine;
            end;
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        HumanResourcesSetupRec.GET;
        HumanResourcesSetupRec.TESTFIELD("Training Need Nos");
        IF Code='' THEN
        NoSeriesManagement.InitSeries(HumanResourcesSetupRec."Training Need Nos",xRec."No. Series",0D,Code,"No. Series");
    end;

    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
        HumanResourcesSetupRec: Record "Human Resources Setup";
        DimensionRec: Record "Dimension Value";
        VendorRec: Record Vendor;
        EmpRec: Record "HR Employee";
}

