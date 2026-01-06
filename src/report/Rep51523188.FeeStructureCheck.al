

report 51523188 "Fee Structure Check"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Fee Structure Check.rdlc';

    dataset
    {
        dataitem("Programme Stages"; "Programme Stages")
        {
            RequestFilterFields = "Programme Code", "Code", "Semester Filter";
            column(ProgrammeCode_; "Programme Stages"."Programme Code")
            {
            }
            column(StageCode_; "Programme Stages".Code)
            {
            }
            column(Semester_; SemsterCode)
            {
            }
            column(MissingStructure_; MissingStructure)
            {
            }

            trigger OnAfterGetRecord()
            begin
                FeebyStage.RESET;
                FeebyStage.SETRANGE("Programme Code", "Programme Stages"."Programme Code");
                FeebyStage.SETRANGE("Stage Code", "Programme Stages".Code);
                FeebyStage.SETRANGE(Semester, SemsterCode);
                IF FeebyStage.FIND('-') THEN BEGIN
                    CurrReport.SKIP;
                END;

                MissingStructure := TRUE;
            end;

            trigger OnPreDataItem()
            begin
                //IF Prog.GET(Customer.GETFILTER(Customer."Programme Filter")) THEN BEGIN
                IF SemRec.GET("Programme Stages".GETFILTER("Semester Filter"), 'MAIN') THEN
                    SemsterCode := SemRec.Code;

                IF SemsterCode = '' THEN
                    ERROR('Select Semester');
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

    trigger OnPreReport()
    begin
        CLEAR(SemsterCode);
        CLEAR(MissingStructure);
    end;

    var
        MissingStructure: Boolean;
        FeebyStage: Record "Fee By Stage";
        SemsterCode: Code[20];
        SemRec: Record Semester;
}

