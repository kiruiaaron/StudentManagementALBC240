
report 51523132 "Generate Fees structure"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Generate Fees structure.rdlc';

    dataset
    {
        dataitem("Fee By Stage"; "Fee By Stage")
        {
            column(ProgrammeCode_FeeByStage; "Fee By Stage"."Programme Code")
            {
            }
            column(StageCode_FeeByStage; "Fee By Stage"."Stage Code")
            {
            }
            column(SettlemetType_FeeByStage; "Fee By Stage"."Settlemet Type")
            {
            }
            column(BreakDown_FeeByStage; "Fee By Stage"."Break Down")
            {
            }
            column(Semester_FeeByStage; "Fee By Stage".Semester)
            {
            }
            column(StudentType_FeeByStage; "Fee By Stage"."Student Type")
            {
            }
            column(Campus_FeeByStage; "Fee By Stage".Campus)
            {
            }
            column(ProgrammeCode_; "Fee By Stage"."Programme Code")
            {
            }
            column(StageCode_; "Fee By Stage"."Stage Code")
            {
            }
            column(SettlemetType_; "Fee By Stage"."Settlemet Type")
            {
            }
            column(BreakDown_; "Fee By Stage"."Break Down")
            {
            }
            column(StudentType_; "Fee By Stage"."Student Type")
            {
            }
            column(Campus_; "Fee By Stage".Campus)
            {
            }
            column(Semester; GNewSem)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //Programme Code,Stage Code,Semester,Student Type,Settlemet Type,Seq.,Group,Campus,Fees Type
                GFeeByStage.SETRANGE("Programme Code", "Programme Code");
                GFeeByStage.SETRANGE("Stage Code", "Stage Code");
                GFeeByStage.SETRANGE("Student Type", "Student Type");
                GFeeByStage.SETRANGE("Settlemet Type", "Settlemet Type");
                GFeeByStage.SETRANGE("Seq.", "Seq.");
                GFeeByStage.SETRANGE(Group, Group);
                GFeeByStage.SETRANGE(Campus, Campus);
                GFeeByStage.SETRANGE("Fees Type", "Fees Type");
                GFeeByStage.SETRANGE(Semester, GNewSem);
                IF GFeeByStage.FINDFIRST THEN
                    CurrReport.SKIP
                ELSE BEGIN
                    GFeeByStage.INIT;
                    GFeeByStage.TRANSFERFIELDS("Fee By Stage");
                    GFeeByStage.Semester := GNewSem;
                    GFeeByStage.INSERT;
                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(GNewFee; GNewFee)
                {
                }
                group("Report Filters")
                {
                    field("Copy To Semester"; GNewSem)
                    {
                        TableRelation = "Programme Semesters".Semester;
                    }
                    field(GNewFeeAmnt; GNewFeeAmnt)
                    {
                        Visible = false;
                    }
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

    trigger OnPostReport()
    begin
        MESSAGE('Fees Structure Updated!');
    end;

    trigger OnPreReport()
    begin
        /* IF GUserRec.GET(USERID) AND NOT (GUserRec."Finance Controller") THEN
            ERROR('You Are NOT Allowed to Run This REPORT. Kindly contact the Finance Controller');

        IF GNewSem = '' THEN
            ERROR('Please Provide the Correct New Semester'); *///TODO
    end;

    var
        GSem: Code[20];
        GNewSem: Code[20];
        GCampus: Code[20];
        GStudType: Option " ","Full Time","Part Time","Distance Learning",Weekend;
        GNewFeeAmnt: Decimal;
        GNewFee: Boolean;
        GVisible: Boolean;
        GFeeByStage: Record "Fee By Stage";
        GUserRec: Record "User Setup";
        GHREmp: Record "HR Employee";
}

