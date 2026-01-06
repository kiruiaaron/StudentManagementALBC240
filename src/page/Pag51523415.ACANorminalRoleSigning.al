page 51523415 "ACA-Norminal Role Signing"
{
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Course Registration";

    layout
    {
        area(content)
        {
            group(Filters)
            {
                Caption = '&View Filters';
                field(AcadYear; AcadYear)
                {
                    Caption = 'Academic Year';
                    TableRelation = "Academic Year".Code;

                    trigger OnValidate()
                    begin
                        applyFilters();
                    end;
                }
                // field(semester; semesterz1)
                // {
                //     Caption = 'Semester Filter';
                //     TableRelation = Semester.Code;

                //     trigger OnValidate()
                //     begin
                //         IF AcadYear = '' THEN ERROR('Specify the Academic Year First!');
                //         applyFilters();
                //     end;
                // }//todo
            }
            repeater(Group)
            {
                field("Student No."; Rec."Student No.")
                {
                    Editable = false;
                }
                field("Student Name"; Rec."Student Name")
                {
                    Editable = false;
                }
                field(Programme; Rec.Programme)
                {
                    Editable = false;
                }
                field(Stage; Rec.Stage)
                {
                    Editable = false;
                }
                field("Settlement Type"; Rec."Settlement Type")
                {
                    Editable = false;
                }
                field("Academic Year"; Rec."Academic Year")
                {
                    Editable = false;
                }
                field(Semester; Rec.Semester)
                {
                    Editable = false;
                }
                field("Total Billed"; Rec."Total Billed")
                {
                    Editable = false;
                }
                field(Balance; Rec.Balance)
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        /*acadYearTable.RESET;
        acadYearTable.SETRANGE(acadYearTable.Current,TRUE);
        IF acadYearTable.FIND('-') THEN
        AcadYear:=acadYearTable.Code;

       SemTable.RESET;
       SemTable.SETRANGE(SemTable."Current Semester",TRUE);
       IF SemTable.FIND('-') THEN
       semesterz1:=SemTable.Code;
             */
        //IF ((AcadYear='') OR (semesterz1='')) THEN ERROR('The Academic Year and Semester setups are not done.')

    end;

    var
        AcadYear: Code[20];
        semesterz1: Code[20];
        acadYearTable: Record "Academic Year";
        SemTable: Record Semester;

    procedure applyFilters()
    begin
        Rec.SETFILTER("Academic Year", AcadYear);
        Rec.SETFILTER(Semester, semesterz1);
        CurrPage.UPDATE;
    end;
}

