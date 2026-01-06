page 51523070 "Lecturers Units/Subjects"
{
    PageType = ListPart;
    SourceTable = "Lecturers Units";

    layout
    {
        area(content)
        {
            repeater(" ")
            {
                field(Programme;Rec.Programme)
                {
                }
                field(Stage;Rec.Stage)
                {
                }
                field(Semester;Rec.Semester)
                {
                }
                field(Unit;Rec.Unit)
                {
                }
                field(Description;Units.Desription)
                {
                    Caption = 'Description';
                }
                field("Full Time/Part Time";Rec."Full Time/Part Time")
                {
                }
                field("Can Edit";Rec."Can Edit")
                {
                }
                field("Minimum Contracted";Rec."Minimum Contracted")
                {
                }
                field("Available From";Rec."Available From")
                {
                }
                field("Available To";Rec."Available To")
                {
                }
                field("No. Of Hours";Rec."No. Of Hours")
                {
                }
                field(Class;Rec.Class)
                {
                }
                field("Time Table Hours";Rec."Time Table Hours")
                {
                }
                field("Unit Class";Rec."Unit Class")
                {
                }
                field(Allocation;Rec.Allocation)
                {
                }
                field("No. Of Hours Contracted";Rec."No. Of Hours Contracted")
                {
                    Caption = 'Contracted Hours ';
                }
                field(Remarks;Rec.Remarks)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CampusAllocations)
            {
                Caption = 'Campus Allocations';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    LecturerCampusAllocation: Record "Lecturer Campus Allocation";
                begin
                    LecturerCampusAllocation.RESET;
                    LecturerCampusAllocation.SETRANGE("Programme Code", Rec.Programme);
                    LecturerCampusAllocation.SETRANGE("Stage Code", Rec.Stage);
                    LecturerCampusAllocation.SETRANGE("Unit Code", Rec.Unit);
                    LecturerCampusAllocation.SETRANGE("Semester Code", Rec.Semester);
                    LecturerCampusAllocation.SETRANGE("Lecturer Code", Rec.Lecturer);
                    PAGE.RUN(51523775, LecturerCampusAllocation);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Units.RESET;
        IF Units.GET(Rec.Programme,Rec.Stage,Rec.Unit) THEN;
    end;

    trigger OnOpenPage()
    var
        ProgrammeSemestersRec: Record "Programme Semesters";
        CurrentSemester: Text;
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Previous Semester");
        ApplicationSetup.TESTFIELD("Current Semester");
        Rec.SETFILTER(Semester, '%1|%2', ApplicationSetup."Previous Semester",ApplicationSetup."Current Semester");

        Rec.SETCURRENTKEY(Semester);
        Rec.ASCENDING(FALSE);
        CurrPage.UPDATE(TRUE);
    end;

    var
        Units: Record "Units/Subjects.";
        ProgSemesters: Record "Programme Semesters";
        ApplicationSetup: Record "Application Setup";
}

