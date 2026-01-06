report 51523734 "Extract Current Project Units"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"Student Units")
        {

            trigger OnAfterGetRecord()
            var
                StudentUnitsPrev: Record "Student Units";
            begin
                ProcessedRecords+= 1;

                UnitsSubjects.RESET;
                UnitsSubjects.SETRANGE("Programme Code",Programme);
                UnitsSubjects.SETRANGE(Code,Unit);
                IF UnitsSubjects.FINDFIRST THEN;

                ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);
                ProgressWindow.UPDATE(2,Programme);
                ProgressWindow.UPDATE(3,Unit);
                ProgressWindow.UPDATE(4,UnitsSubjects.Desription);

                IF (STRPOS(UnitsSubjects.Desription, 'Research Project') > 0) OR (STRPOS(UnitsSubjects.Desription, 'Attachment')>0)
                  OR (STRPOS(UnitsSubjects.Desription, 'Teaching Practice')>0)  THEN;
                 //todo ExtractCurrentStudents(UnitsSubjects,SemesterCode)
                //todo ELSE
                  CurrReport.SKIP;
            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.CLOSE;
            end;

            trigger OnPreDataItem()
            begin
                IF SemesterCode='' THEN
                 ERROR(Error000);
                SETRANGE(Semester,SemesterCode);
                SETFILTER("Student No.",'<>%1','');
                SETRANGE("Project Unit",TRUE);

                ProcessedRecords:=0;
                TotalRecords:=COUNT;

                LecturerSupervision.RESET;
                LecturerSupervision.SETRANGE("Semester Code",SemesterCode);
                LecturerSupervision.DELETEALL;

                ProgressWindow.OPEN('Extracting Current Units...@1@@@@@@@@@@\'+
                                    'Programme                  #2##########\'+
                                    'Unit Code                  #3##########\'+
                                    'Unit Name                  #4##########\');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(SemesterCode;SemesterCode)
                {
                    Caption = 'Semester';
                 //todo  TableRelation = Semester WHERE ("Current Semester"=FILTER(true),
                  //                                  Campus=CONST(MAIN));
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        SemesterCode: Code[20];
        Error000: Label 'Semester cannot be blank';
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        ProgressWindow: Dialog;
        UnitsSubjects: Record "Units/Subjects.";
        LecturerSupervision: Record "51523425";

    procedure ExtractCurrentStudents(StudentUnits: Record "Student Units";UnitsSubjects: Record "Units/Subjects.";SemesterCode: Code[20])
    var
        Customer: Record Customer;
    begin
        Customer.GET(StudentUnits."Student No.");
        IF NOT LecturerSupervision.GET(SemesterCode,StudentUnits."Student No.",StudentUnits.Unit) THEN BEGIN
          LecturerSupervision."Semester Code":=SemesterCode;
          LecturerSupervision."Student No.":=StudentUnits."Student No.";
          LecturerSupervision."Student Name":=Customer.Name;
          LecturerSupervision."Programme Code":=StudentUnits.Programme;
          LecturerSupervision."Unit Code":=StudentUnits.Unit;
          LecturerSupervision."Unit Name":=UnitsSubjects.Desription;
          LecturerSupervision.INSERT;
        END;
    end;
}

