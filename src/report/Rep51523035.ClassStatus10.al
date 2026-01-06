
report 51523035 "Class Status 10"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Class Status 10.rdlc';
    WordLayout = './src/reportLayouts/Class Status 10.docx';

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

            trigger OnAfterGetRecord()
            begin
                TTable.RESET;
                TTable.SETRANGE(TTable.Programme, "Units/Subjects."."Programme Code");
                TTable.SETRANGE(TTable.Stage, "Units/Subjects."."Stage Code");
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
}

