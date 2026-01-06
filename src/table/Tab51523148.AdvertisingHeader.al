table 51523148 "Advertising Header"
{

    fields
    {
        field(1;"No.";Code[20])
        {
            Editable = false;
        }
        field(2;"Job ID";Code[20])
        {
            TableRelation = "Company jobs"."Job ID";

            trigger OnValidate()
            begin
                Jobs.RESET;
                Jobs.SETRANGE(Jobs."Job ID","Job ID");
                IF Jobs.FIND('-') THEN
                Description:=Jobs."Job Description";
            end;
        }
        field(3;Date;Date)
        {
        }
        field(4;Priority;Option)
        {
            OptionCaption = 'High,Medium,Low';
            OptionMembers = High,Medium,Low;
        }
        field(5;Positions;Integer)
        {
        }
        field(6;Approved;Boolean)
        {

            trigger OnValidate()
            begin
                "Date Approved":=TODAY;
            end;
        }
        field(7;"Date Approved";Date)
        {
        }
        field(8;Description;Text[200])
        {
        }
        field(9;Stage;Code[20])
        {
            FieldClass = FlowFilter;

            trigger OnValidate()
            begin
                /*
                RShort.RESET;
                RShort.SETRANGE(RShort."Need Code","Need Code");
                RShort.SETRANGE(RShort."Stage Code",Stage);
                RShort.CALCSUMS(RShort."Desired Score");
                Score:=RShort."Desired Score";
                */

            end;
        }
        field(10;Score;Decimal)
        {
        }
        field(11;"Stage Code";Code[20])
        {
        }
        field(12;Qualified;Boolean)
        {
        }
        field(13;"No Filter";Integer)
        {
            FieldClass = FlowFilter;
        }
        field(14;"Start Date";Date)
        {
        }
        field(15;"End Date";Date)
        {
        }
        field(16;"Documentation Link";Text[200])
        {
        }
        field(17;"Turn Around Time";Integer)
        {
            Editable = false;
        }
        field(18;Status;Option)
        {
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
        }
        field(19;"No. Series";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(20;"Requisition No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee Requisitions"."Requisition No." WHERE (Status=FILTER(Approved));

            trigger OnValidate()
            begin
                HREmployeeRequisitionsRec.RESET;
                HREmployeeRequisitionsRec.SETRANGE("Requisition No.","Requisition No.");
                IF HREmployeeRequisitionsRec.FINDFIRST THEN BEGIN
                  "Job ID":=HREmployeeRequisitionsRec."Job ID";
                  "Job Description":=HREmployeeRequisitionsRec."Job Description";
                  Description:=HREmployeeRequisitionsRec."Reason for Request(Other)";
                  Priority:=HREmployeeRequisitionsRec.Priority;
                  Positions:=HREmployeeRequisitionsRec."Required Positions";
                  END;
            end;
        }
        field(21;"Job Description";Text[200])
        {
            Editable = false;
        }
        field(22;"PR No.";Code[20])
        {
            Caption = 'Purchase Requisition No.';
            DataClassification = ToBeClassified;
        }
        field(23;"RFQ Created";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(24;"RFQ No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(25;"PR Created";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(26;"Job Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Closed';
            OptionMembers = Open,Closed;
        }
    }

    keys
    {
        key(Key1;"No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        HumanResourcesSetupRec.GET;
        IF "No."=''
          THEN BEGIN
            HumanResourcesSetupRec.TESTFIELD("Recruitment Need Nos");
            NoSeriesManagement.InitSeries(HumanResourcesSetupRec."Recruitment Need Nos",xRec."No. Series",0D,"No.","No. Series");
            Date:=TODAY;
            END;
    end;

    var
        Jobs: Record "51523050";
        HumanResourcesSetupRec: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        HREmployeeRequisitionsRec: Record "51523283";
}

