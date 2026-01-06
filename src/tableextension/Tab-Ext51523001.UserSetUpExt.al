tableextension 51523001 UserSetUpExt extends "User Setup"
{
    fields
    {
        field(50000;"Unlimited PV Amount Approval";Boolean)
        {
        }
        field(50001;"PV Amount Approval Limit";Decimal)
        {
        }
        field(50002;"Unlimited PettyAmount Approval";Boolean)
        {
        }
        field(50003;"Petty C Amount Approval Limit";Decimal)
        {
        }
        field(50004;"Unlimited Imprest Amt Approval";Boolean)
        {
        }
        field(50005;"Imprest Amount Approval Limit";Decimal)
        {
        }
        field(50006;"Unlimited Store RqAmt Approval";Boolean)
        {
        }
        field(50007;"Store Req. Amt Approval Limit";Decimal)
        {
        }
        field(50008;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(50009;"Shortcut Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));
        }
        field(50010;"Shortcut Dimension 3 Code";Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(50011;"Shortcut Dimension 4 Code";Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(4));
        }
        field(50012;"Unlimited ImprestSurr Amt Appr";Boolean)
        {
        }
        field(50013;"ImprestSurr Amt Approval Limit";Decimal)
        {
        }
        field(50014;"Unlimited Interbank Amt Appr";Boolean)
        {
        }
        field(50015;"Interbank Amt Approval Limit";Decimal)
        {
        }
        field(50016;"Imprest Account";Code[20])
        {
            TableRelation = Customer."No.";
        }
        field(50017;"Post JVs";Boolean)
        {
        }
        field(50018;MultiLogin;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50019;"No. Sessions";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50050;"Allow Reversal";Boolean)
        {
        }
        field(50051;"Allow Exemption Leter Printing";Boolean)
        {
        }
        field(50052;"Allow Stopping of Registration";Boolean)
        {
        }
        field(50053;"Allow adding/dropping of Units";Boolean)
        {
        }
        field(50054;"Allow Exemption Entry";Boolean)
        {
        }
        field(50055;"Allow Marks Cancellation";Boolean)
        {
        }
        field(50056;Picture;BLOB)
        {
            Caption = 'Signature';
            SubType = Bitmap;
        }
        field(50057;"Allow Exemption on Exam Card";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50060;"Permanent Payroll";Boolean)
        {
        }
        field(50061;"Contract Payroll";Boolean)
        {
        }
        field(50062;"Employee ID";Code[20])
        {
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                IF EmpRec.GET("Employee ID") THEN BEGIN
                "Shortcut Dimension 3 Code" :=EmpRec."Department Code";

                IF EmpRec."Is HOD" THEN
                  "Leave Apporver":=TRUE;
                END;
            end;
        }
        field(50063;"Finance Controller";Boolean)
        {
        }
        field(50064;"Can Edit Student Reg";Boolean)
        {
        }
        field(50065;"Can Edit Lecturer Units";Boolean)
        {
        }
        field(50066;"NAV Admin";Boolean)
        {
        }
        field(50067;"Create Course Streams";Boolean)
        {
        }
        field(50068;"Can Edit Prog Setup";Boolean)
        {
        }
        field(50069;"Leave Apporver";Boolean)
        {
        }
        field(50070;"Leave Admin";Boolean)
        {
        }
        field(50071;"Payroll Access";Boolean)
        {
        }
        field(50072;"Exam Category";Boolean)
        {
        }
        field(50073;"Name Initials";Text[30])
        {
        }
        field(50074;"Can Release Exams";Boolean)
        {
        }
        field(50075;"Can Delete Dock Links";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50076;"PR Committee Approver";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50077;"Forward To VC Visible";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50078;"View All Approvals";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50079;"Procurement Officer";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50080;"Can Cancel Approval Entries";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50081;"Journal Batch Approver";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50082;"Can Create Journal Batch";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50083;"Is Survey Administrator";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50084;"Is Exam Administrator";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50085;"Is Exam Invigilator";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    Var
    EmpRec: Record "HR Employee";
}
