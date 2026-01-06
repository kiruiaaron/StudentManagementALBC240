
report 51523028 "Sort Score Sheet"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Sort Score Sheet.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            DataItemTableView = SORTING(Programme, Stage, Unit, Semester, "Reg. Transacton ID", "Student No.");
            RequestFilterFields = Programme, Stage, Semester;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Student_Units__Student_No__; "Student No.")
            {
            }
            column(Student_Units_Programme; Programme)
            {
            }
            column(AdmissionNo_StudentUnits; "Student Units"."Admission No.")
            {
            }
            column(Student_Units_Stage; Stage)
            {
            }
            column(Student_Units_Unit; Unit)
            {
            }
            column(Student_Units__Total_Score_; "Total Score")
            {
            }
            column(Student_UnitsCaption; Student_UnitsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Student_Units__Reg__Transacton_ID_Caption; FIELDCAPTION("Reg. Transacton ID"))
            {
            }
            column(Student_Units__Student_No__Caption; FIELDCAPTION("Student No."))
            {
            }
            column(Student_Units_ProgrammeCaption; FIELDCAPTION(Programme))
            {
            }
            column(Student_Units_StageCaption; FIELDCAPTION(Stage))
            {
            }
            column(Student_Units_UnitCaption; FIELDCAPTION(Unit))
            {
            }
            column(Student_Units__Admission_No_Caption; FIELDCAPTION("Admission No."))
            {
            }
            column(Student_Units_Semester; Semester)
            {
            }

            trigger OnAfterGetRecord()
            begin

                Creg.RESET;
                Creg.SETRANGE(Creg."Reg. Transacton ID", "Student Units"."Reg. Transacton ID");
                IF Creg.FIND('-') THEN BEGIN
                    "Student Units"."Admission No." := Creg."Admission No.";
                    "Student Units".MODIFY;
                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Student_UnitsCaptionLbl: Label 'Student Units';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Creg: Record "Course Registration";
}

