page 51523096 "Fee By Stage"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Fee By Stage";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Programme Code"; Rec."Programme Code")
                {
                }
                field("Stage Code"; Rec."Stage Code")
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Student Type"; Rec."Student Type")
                {
                }
                field("Settlemet Type"; Rec."Settlemet Type")
                {
                }
                field("Seq."; Rec."Seq.")
                {
                }
                field("Break Down"; Rec."Break Down")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Fees Type"; Rec."Fees Type")
                {
                }
                field("Examination Fee"; Rec."Examination Fee")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Charges)
            {
                Image = Allocations;
                Promoted = true;
            }
            action("New Students Charges")
            {
                Image = AllocatedCapacity;
            }
            action("Create New Fees Structure")
            {
                Image = AdjustEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //Programme Code,Stage Code,Semester,Student Type,Settlemet Type,Seq.,Group,Campus,Fees Type
                    GFeeByStage.RESET;
                    GFeeByStage.SETRANGE("Programme Code", Rec."Programme Code");
                    GFeeByStage.SETRANGE("Stage Code", Rec."Stage Code");
                    GFeeByStage.SETRANGE(Semester, Rec.Semester);
                    GFeeByStage.SETRANGE("Student Type",Rec."Student Type");
                    GFeeByStage.SETRANGE(Campus,Rec.Campus);
                    GFeeByStage.SETRANGE("Fees Type",Rec."Fees Type");
                    IF GFeeByStage.FIND('-') THEN
                        REPORT.RUN(50151, TRUE, FALSE, GFeeByStage);

                end;
            }
            action(ImportFeeStucture)
            {
                Image = ImportExcel;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    varXmlFile: File;
                    varOutputStream: InStream;
                begin
                    //todo  GImportFeeStru.RUN;
                    CLEARALL;
                end;
            }
        }
    }

    var
        GFeeByStage: Record "Fee By Stage";
    //todo  GImportFeeStru: XMLport "51523017";
}

