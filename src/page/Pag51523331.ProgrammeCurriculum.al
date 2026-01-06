page 51523331 "Programme Curriculum"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Programme Curriculum";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Programme Code"; Rec."Programme Code")
                {
                }
                field("Year Option"; Rec."Year Option")
                {
                }
                field(Unit; Rec.Unit)
                {
                }
                field("GSS Curriculum"; Rec."GSS Curriculum")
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
            action("Import Programme Curriculumn")
            {
                Image = ImportExcel;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    varXmlFile: File;
                    varOutputStream: InStream;
                begin
                    //todo  GImportProgCurr.RUN;
                    CLEARALL;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        /*GStudentRec.RESET;
        GStudentRec.SETRANGE("Student No.",'11/11510');
        IF GStudentRec.FIND('-') THEN BEGIN
          REPEAT
          GProgCurr.INIT;
          GProgCurr.Unit:=GStudentRec.Unit;
          GProgCurr."Programme Code":=GStudentRec.Programme;
          IF NOT GProgCurr.GET(GProgCurr.Unit) THEN
            GProgCurr.INSERT;
          UNTIL GStudentRec.NEXT=0;
        END*/

    end;

    var
        GStudentRec: Record "Student Units";
        GProgCurr: Record "Programme Curriculum";
    //todo GImportProgCurr: XMLport 51523018;
}

