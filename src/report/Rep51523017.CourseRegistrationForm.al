
report 51523017 "Course Registration Form"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Course Registration Form.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Reg. Transacton ID", "Student No.", Programme, Semester, Stage);
            RequestFilterFields = "Reg. Transacton ID", "Student No.", Programme, Semester, "Register for", Stage, Unit, "Student Type";
            column(Course_Registration__Student_No__; "Student No.")
            {
            }
            column(Course_Registration__Registration_Date_; "Registration Date")
            {
            }
            column(Course_Registration__Student_Type_; "Student Type")
            {
            }
            column(Stages_Description; Stages.Description)
            {
            }
            column(Prog_Description; Prog.Description)
            {
            }
            column(Cust_Name; Cust.Name)
            {
            }
            column(Course_Registration__Student_No__Caption; FIELDCAPTION("Student No."))
            {
            }
            column(Course_Registration__Registration_Date_Caption; FIELDCAPTION("Registration Date"))
            {
            }
            column(Course_Registration__Student_Type_Caption; FIELDCAPTION("Student Type"))
            {
            }
            column(MULTIMEDIA_UNIVERSITY_COURSE_REGISTRATION_FORMCaption; MULTIMEDIA_UNIVERSITY_COURSE_REGISTRATION_FORMCaptionLbl)
            {
            }
            column(Units_Taken_Caption; Units_Taken_CaptionLbl)
            {
            }
            column(LevelCaption; LevelCaptionLbl)
            {
            }
            column(ProgrammeCaption; ProgrammeCaptionLbl)
            {
            }
            column(NamesCaption; NamesCaptionLbl)
            {
            }
            column(Course_Registration_Reg__Transacton_ID; "Reg. Transacton ID")
            {
            }
            column(Course_Registration_Programme; Programme)
            {
            }
            column(Course_Registration_Semester; Semester)
            {
            }
            column(Course_Registration_Register_for; "Register for")
            {
            }
            column(Course_Registration_Stage; Stage)
            {
            }
            column(Course_Registration_Unit; Unit)
            {
            }
            dataitem(DataItem2992; "Student Units")
            {
                DataItemLink = "Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                               "Student No." = FIELD("Student No.");
                DataItemTableView = WHERE(Taken = CONST(true));
                column(Student_Units_Unit; Unit)
                {
                }
                column(UDesc; UDesc)
                {
                }
                column(Signature_Caption; Signature_CaptionLbl)
                {
                }
                column(Student_Units_Programme; Programme)
                {
                }
                column(Student_Units_Stage; Stage)
                {
                }
                column(Student_Units_Semester; Semester)
                {
                }
                column(Student_Units_Reg__Transacton_ID; "Reg. Transacton ID")
                {
                }
                column(Student_Units_Student_No_; "Student No.")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    UDesc := '';
                    Units.RESET;
                    //Units.SETRANGE(Units."Programme Code","Student Units".Programme);
                    Units.SETRANGE(Units.Code, Unit);
                    IF Units.FIND('-') THEN
                        UDesc := Units.Desription;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF Cust.GET("Course Registration"."Student No.") THEN
                    RFound := TRUE;
                Prog.SETRANGE(Prog.Code, "Course Registration".Programme);
                IF Prog.FIND('-') THEN BEGIN
                    RFound := TRUE;
                    ProgDesc := Prog.Description;
                END;
                IF Stages.GET("Course Registration".Programme, "Course Registration".Stage) THEN
                    RFound := TRUE;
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
        MULTIMEDIA_UNIVERSITY_COURSE_REGISTRATION_FORMCaptionLbl: Label 'MULTIMEDIA UNIVERSITY COURSE REGISTRATION FORM';
        Cust: Record Customer;
        Prog: Record Programme;
        Stages: Record "Programme Stages";
        RFound: Boolean;
        UDesc: Text[200];
        Units: Record "Units/Subjects";
        ProgDesc: Code[250];
        Units_Taken_CaptionLbl: Label 'Units Taken:';
        LevelCaptionLbl: Label 'Level';
        ProgrammeCaptionLbl: Label 'Programme';
        NamesCaptionLbl: Label 'Names';
        Signature_CaptionLbl: Label 'Signature:';
}

