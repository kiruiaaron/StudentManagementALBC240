

page 51523079 "Programme Semesters"
{
    Description = '<>    ';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Programme Semesters";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Semester; Rec.Semester)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Desc; Desc)
                {
                    Caption = 'Description';
                    Editable = false;
                }
                field(Current; Rec.Current)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Allow Online Results"; Rec."Allow Online Results")
                {
                }
                field(Test; Rec.Test)
                {
                }
                field("Programme Code"; Rec."Programme Code")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
                field("Exam Period"; Rec."Exam Period")
                {
                }
                field("Previous Semester"; Rec."Previous Semester")
                {
                }
                field("Activate Special Reg"; Rec."Activate Special Reg")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
        }
        area(processing)
        {
            action("Create New Programme Semesters")
            {
                Image = CreateLinesFromTimesheet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    GProgSemesters: Record "Programme Semesters";
                begin
                    //Programme Code,Semester,Campus
                    GProgSemesters.RESET;
                    GProgSemesters.SETRANGE("Programme Code", Rec."Programme Code");
                    GProgSemesters.SETRANGE(Semester, Rec.Semester);
                    IF GProgSemesters.FIND('-') THEN
                        REPORT.RUN(50154, TRUE, FALSE, GProgSemesters);
                end;
            }
            action("Import Programme Semesters")
            {
                Image = ImportExcel;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    varXmlFile: File;
                    varOutputStream: InStream;
                begin
                    //todo GImportSem.RUN;
                    CLEARALL;
                end;
            }
            action("Release Online Results")
            {
                Image = CreatePutAway;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    GProgSemesters: Record "Programme Semesters";
                begin
                    //Programme Code,Semester,Campus
                    GProgSemesters.RESET;
                    GProgSemesters.SETRANGE("Programme Code", Rec."Programme Code");
                    GProgSemesters.SETRANGE(Semester, Rec.Semester);
                    IF GProgSemesters.FIND('-') THEN
                        REPORT.RUN(50154, TRUE, FALSE, GProgSemesters);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IF Sem.GET(Rec.Semester) THEN
            Desc := Sem.Description
        ELSE
            Desc := '';
    end;

    var
        Sem: Record Semester;
        Desc: Text[200];
    //todo GImportSem: XMLport "51523016";
}

