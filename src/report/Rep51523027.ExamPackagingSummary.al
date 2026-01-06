report 51523027 "Exam Packaging Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Packaging Summary.rdlc';
    WordLayout = './src/reportLayouts/Exam Packaging Summary.docx';

    dataset
    {
        dataitem("Units/Subjects."; "Units/Subjects.")
        {
            DataItemTableView = SORTING("Programme Code", "Stage Code", Code, "Programme Option");
            RequestFilterFields = "Programme Code", "Stage Code", "Code";
            column(USERID; USERID)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Date; FORMAT(TODAY, 0, 4))
            {
            }
            column(PAGENO; CurrReport.PAGENO)
            {
            }
            column(Code_UnitsSubjects; "Units/Subjects.".Code)
            {
            }
            column(ProgrammeCode_UnitsSubjects; "Units/Subjects."."Programme Code")
            {
            }
            column(Desription_UnitsSubjects; "Units/Subjects.".Desription)
            {
            }
            column(Section; Section)
            {
            }
            column(StudentsRegistered_UnitsSubjects; "Units/Subjects."."Students Registered")
            {
            }
            column(MaximumCapacity_UnitsSubjects; "Units/Subjects."."Maximum Capacity")
            {
            }
            column(Lecturer; Lecturer)
            {
            }
            column(FullTime_; "Units/Subjects."."Full Time Students")
            {
            }
            column(PartTime_; "Units/Subjects."."Part Time Students")
            {
            }
            column(WeekendTime_; "Units/Subjects."."Weekend Students")
            {
            }
            column(AllStudents_; "Units/Subjects."."Part Time Students" + "Units/Subjects."."Full Time Students" + "Units/Subjects."."Weekend Students")
            {
            }

            trigger OnAfterGetRecord()
            begin
                // CALCFIELDS("Units/Subjects."."Full Time Students","Units/Subjects."."Part Time Students","Units/Subjects."."Weekend Students","Units/Subjects."."Registered Students");
                /*StudUnit.RESET;
                StudUnit.SETRANGE(StudUnit.Unit,"Units/Subjects.".Code);
                StudUnit.SETRANGE(StudUnit.Programme,"Units/Subjects."."Programme Code");
                StudUnit.SETFILTER(StudUnit.Semester,"Units/Subjects.".GETFILTER("Units/Subjects."."Semester Filter"));
                StudUnit.SETFILTER(StudUnit.Campus,"Units/Subjects.".GETFILTER("Units/Subjects."."Campus Filter"));
                IF StudUnit.FIND('-') THEN BEGIN
                REPEAT
                StudUnit.CALCFIELDS(StudUnit.Campus);
                StudUnit."Campus Code":=StudUnit.Campus;
                StudUnit.MODIFY;
                UNTIL StudUnit.NEXT=0;
                END;*/ // Remove by JK

                TTable.RESET;
                TTable.SETRANGE(TTable.Programme, "Units/Subjects."."Programme Code");
                TTable.SETFILTER(TTable.Stage, "Units/Subjects.".GETFILTER("Units/Subjects."."Stage Code"));
                TTable.SETRANGE(TTable.Unit, "Units/Subjects.".Code);
                IF TTable.FIND('-') THEN BEGIN
                    Lecturer := TTable.Lecturer;
                END;

            end;

            trigger OnPreDataItem()
            begin

                LastFieldNo := FIELDNO("Programme Code");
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
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Lecturer: Code[20];
        Section: Code[20];
        TTable: Record "Time Table";
        StudUnit: Record "Student Units";
}

