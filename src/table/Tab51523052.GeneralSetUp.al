
    
table 51523052 "General Set-Up"
{

    fields
    {
        field(1;"Student Nos.";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(2;"Registration Nos.";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(3;"Primary Key";Code[10])
        {
        }
        field(4;"Receipt Nos.";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(5;"Defered Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(6;"Transaction Nos.";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(7;"Over Payment Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(8;"Pre-Payment Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(9;"Allow Posting From";Date)
        {
        }
        field(10;"Allow Posting To";Date)
        {
        }
        field(11;"Unallocated Rcpts Account";Code[20])
        {
            TableRelation = Customer;
        }
        field(12;"Further Info Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(13;"Medical Condition Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(14;"Attachment Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(15;"Enquiry Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(16;"Application Fee";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(17;"Clearance Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(18;"Proforma Nos";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(19;"Base Date";Date)
        {
        }
        field(20;"Max Hours Continiously";Decimal)
        {
        }
        field(21;"Max Hours Weekly";Decimal)
        {
        }
        field(22;"Max Days Per Week";Integer)
        {
        }
        field(23;"Max Lecturer Hours Daily";Decimal)
        {
        }
        field(24;"Max Lecturer Days Per Week";Decimal)
        {
        }
        field(25;"Application Receipt Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(26;"Minimum Attendance Perc.(%)";Decimal)
        {
            MaxValue = 100;
            MinValue = 0;
        }
        field(27;"Use Units From Time Table";Boolean)
        {
        }
        field(28;"Impt. Unit";Code[20])
        {
        }
        field(29;"Impt. Staff";Code[20])
        {
        }
        field(30;"Impt. Semester";Code[20])
        {
        }
        field(31;"Impt. Stage";Code[20])
        {
        }
        field(32;"Impt. RegID";Code[20])
        {
        }
        field(33;"Impt. Category";Code[20])
        {
        }
        field(34;"Impt. Programme";Code[20])
        {
        }
        field(35;"Pass List Header Label";Text[250])
        {
        }
        field(36;"Fail List Header Label";Text[250])
        {
        }
        field(37;"Supp List Header Label";Text[250])
        {
        }
        field(38;"Allow Units Add. in Posted Sem";Boolean)
        {
        }
        field(39;"Auto Send Application Letter";Boolean)
        {
        }
        field(40;"Registrar Email";Text[100])
        {
        }
        field(42;"Provisional Admission Period";DateFormula)
        {
        }
        field(43;"File Path";Text[150])
        {
        }
        field(50000;"Fail List Footer Label";Text[250])
        {
        }
        field(50001;"Supp List Footer Label";Text[250])
        {
        }
        field(50002;"Pass List Footer Label";Text[250])
        {
        }
        field(50003;"Class Allowance Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(50004;"Min Allowed Fee Balance";Decimal)
        {
        }
        field(50005;"User ID";Code[30])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(50006;"Reporting Date";Date)
        {
        }
        field(50007;"Class Begin";Date)
        {
        }
        field(50010;"Receipt Journal Template Name";Code[10])
        {
            Caption = 'Receipt Journal Template Name';
            TableRelation = "Gen. Journal Template";
        }
        field(50011;"Receipt Jounal Batch Name";Code[10])
        {
            TableRelation = "Gen. Journal Batch".Name WHERE ("Journal Template Name"=FIELD("Receipt Journal Template Name"));
        }
        field(50012;"Max. Students Per Supervisor";Integer)
        {
        }
        field(50013;"Govt Sponsored Intake Start";Code[20])
        {
            TableRelation = Intake;
        }
        field(50014;"New Diploma Award Category";Code[20])
        {
            TableRelation = "Exam Category";
        }
        field(50015;"Diploma Award Intake Start";Code[10])
        {
            TableRelation = Intake;
        }
        field(50016;"HELB Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50017;"KUCCPS Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50018;"Registrar Name";Text[100])
        {
        }
        field(50019;"Smart Read No";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50020;"Exam Serial No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50021;"Activate Exam Card";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50052;"Document Link Setup";Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(50053;"Application Doc Link Setup";Text[250])
        {
            Caption = 'Application Doc Link Setup';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

