tableextension 51523002 HumanResourceSetupExt extends "Human Resources Setup"

{
    fields{
     field(50000;"Tax Table";Code[10])
        {
            TableRelation = "Bracket Tables";
        }
        field(50001;"Corporation Tax";Decimal)
        {
        }
        field(50002;"Housing Earned Limit";Decimal)
        {
        }
        field(50003;"Pension Limit Percentage";Decimal)
        {
        }
        field(50004;"Pension Limit Amount";Decimal)
        {
        }
        field(50005;"Round Down";Boolean)
        {
        }
        field(50006;"Working Hours";Decimal)
        {
        }
        field(50008;"Payroll Rounding Precision";Decimal)
        {
        }
        field(50009;"Payroll Rounding Type";Option)
        {
            OptionMembers = Nearest,Up,Down;
        }
        field(50010;"Special Duty Table";Code[10])
        {
        }
        field(50011;"CFW Round Deduction code";Code[20])
        {
            TableRelation = "Tariff Codes q";
        }
        field(50012;"BFW Round Earning code";Code[20])
        {
            TableRelation = "Receipts and Payment Types";
        }
        field(50013;"Company overtime hours";Decimal)
        {
        }
        field(50014;"Tax Relief Amount";Decimal)
        {
        }
        field(50015;"Posting Group";Code[20])
        {
            TableRelation = "Employee Posting Group".Code;
        }
        field(50016;"General Payslip Message";Text[100])
        {
        }
        field(50017;"Overtime Indicator";Decimal)
        {
        }
        field(50018;"Bank Charges";Decimal)
        {
        }
        field(50019;"Batch File Path";Text[250])
        {
        }
        field(50020;"Employer Insurance %";Decimal)
        {
        }
        field(50021;"Employee Insurance %";Decimal)
        {
        }
        field(50022;"Overtime Factor";Decimal)
        {
        }
        field(50023;"Default Donor";Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(50024;"Payroll Message";Text[200])
        {
        }
        field(50025;"Leave Nos";Code[10])
        {
            Caption = 'Leave Nos';
            TableRelation = "No. Series";
        }
        field(50026;"Enable Leave Notifications";Boolean)
        {
        }
        field(50027;"Base Calendar";Code[10])
        {
            TableRelation = "Base Calendar".Code;
        }
        field(50028;"HR User ID";Code[20])
        {
            TableRelation = "User Setup";
        }
        field(50029;"Leave Adjustment Nos";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(50030;"Training Application Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50031;"Training Assessment Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50032;"Back To Office Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50033;"Job Application Nos";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50034;"Training Evaluation Nos";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50035;"Applicants Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50036;"Employee Appraisal Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50037;"PayeeRates DateChange";Date)
        {
        }
        field(50038;"Training Need Nos";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(50039;"Recruitment Need Nos";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(50040;"Job Nos";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(50041;"Employee Requisition Nos.";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(50042;"PayeeRates DateRevert";Date)
        {
        }
        field(50043;"Send Separation Email";Boolean)
        {
        }
        field(50044;"Pension Relief Amount";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50045;"NHIF Relief Percentage";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50046;"Lecturer Payroll Nos";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50047;"Payroll Nos";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50048;"Staff Probation App Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50049;"Send Probation Notifications";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50050;"Shortlisting Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50051;"Interview Invitation Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50052;"Committee Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50053;"Recruitment File Path";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50054;"Staff Clearance Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50055;"Interview Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }

    var
        HumanResUnitOfMeasure: Record "Human Resource Unit of Measure";
        EmployeeAbsence: Record "Employee Absence";
        
}