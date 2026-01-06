page 51523747 "Curriculum Units"
{
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Prepare,Invoice,Request Approval';
    SourceTable = "Curriculum Unit";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("Stage Code";Rec."Stage Code")
                {
                }
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Unit Name";Rec."Unit Name")
                {
                }
                field("Short Code";Rec."Short Code")
                {
                }
                field("No. of Students";Rec."No. of Students")
                {
                }
                field("No. of Lecturers";Rec."No. of Lecturers")
                {
                }
                field(Level;Rec.Level)
                {
                }
                field("Semester Code";Rec."Semester Code")
                {
                }
                field("Full Time";Rec."Full Time")
                {
                }
                field("Part Time";Rec."Part Time")
                {
                }
                field(Weekend;Rec.Weekend)
                {
                }
                field("Distance Learning";Rec."Distance Learning")
                {
                }
                field("Room Type";Rec."Room Type")
                {
                }
                field("Slot Period (Hrs)";Rec."Slot Period (Hrs)")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(" ")
            {
                Image = Print;
                action("Import From Excel")
                {
                    Image = Excel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ImportfromExcel: Report "51523725";
                    begin
                        ImportfromExcel.RUN;
                        CurrPage.UPDATE(TRUE);
                    end;
                }
                action("Extract Lecturers")
                {
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ImportfromExcel: Report "51523725";
                        Text000: Label 'Do you want to extract lecturers?';
                    begin
                        IF CONFIRM(Text000,TRUE) THEN
                        //todo  TimetableManagement.ExtractLecturers
                       // ELSE
                          EXIT;
                    end;
                }
                action("Calculate Total Students")
                {
                    Image = CalculateInventory;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        ImportfromExcel: Report "51523725";
                        Text000: Label 'Do you want to calculate total students?';
                    begin
                        IF CONFIRM(Text000,TRUE) THEN
                        //todo  TimetableManagement.CalculateTotalStudents
                        //ELSE
                          EXIT;
                    end;
                }
            }
        }
        area(navigation)
        {
            group("  ")
            {
                Image = Print;
                action("Units Campus")
                {
                    Ellipsis = true;
                    Image = Entries;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    RunObject = Page 51523749;
                  //todo  RunPageLink = "Unit Code"=FIELD("Unit Code");
                }
                action("Units Lecturers")
                {
                    Ellipsis = true;
                    Image = EntriesList;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    RunObject = Page 51523756;
                  //todo  RunPageLink = "Programme Code"=FIELD("Programme Code"),
                    //              "Unit Code"=FIELD("Unit Code");
                }
            }
        }
    }

    var
       //todo TimetableManagement: Codeunit "Course Registration";

    procedure GetLecturers()
    var
        LecturersUnits: Record "Lecturers Units";
        LecturersUnitsPrev: Record "Lecturers Units";
        UnitLecturer: Record "Unit Lecturer";
    begin
    end;
}

