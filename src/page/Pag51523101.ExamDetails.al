
page 51523101 "Exam Details"
{
    DeleteAllowed = false;
    PageType = Worksheet;
    SourceTable = "Units/Subjects";

    layout
    {
        area(content)
        {
            field(ProgrammeFilter; ProgrammeFilter)
            {
                Caption = 'Programme Filter';
                TableRelation = Programme.Code;

                trigger OnValidate()
                begin
                    IF Prog.GET(ProgrammeFilter) THEN;


                    //CurrPage.Marksheet.PAGE.GetExamCaption(ExamCategory);
                    CurrPage.UPDATE;

                    SetMatrixFilter;
                end;
            }
            field(StageFilter; StageFilter)
            {
                Caption = 'Stage Filter';
                TableRelation = "Programme Stages".Code;

                trigger OnValidate()
                begin
                    SetMatrixFilter;
                end;
            }
            field(SemesterFilter; SemesterFilter)
            {
                Caption = 'Semester Filter';
                TableRelation = "Programme Semesters".Semester;

                trigger OnValidate()
                begin
                    SetMatrixFilter;
                end;
            }
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Desription; Rec.Desription)
                {
                }
                field("Students Registered"; Rec."Students Registered")
                {
                }
                field("Exam Status"; Rec."Exam Status")
                {
                }
                field("Details Count"; Rec."Details Count")
                {
                }
                field("Printed Copies"; Rec."Printed Copies")
                {
                }
                field("Issued Copies"; Rec."Issued Copies")
                {
                }
                field("Returned Copies"; Rec."Returned Copies")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        ProgrammeFilter: Code[20];
        SemesterFilter: Code[20];
        StageFilter: Code[20];
        Prog: Record Programme;

    procedure SetMatrixFilter()
    begin
        //CurrPage.Marksheet.PAGE.Load(ProgrammeFilter,StageFilter,SemesterFilter,UnitFilter,ExamCategory,RegisterFor,"Student No. Filter","Class Filter");
        CurrPage.UPDATE;
    end;
}

