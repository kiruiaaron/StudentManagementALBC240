

report 51523180 "Update Student Data"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Student Data.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
           /*  DataItemTableView = WHERE("Customer Type" = FILTER(Student),
                                      "Intake Period" = FILTER(<> ''));
            RequestFilterFields = "No.", "Intake Period"; *///TODO
            column(StudentNo_; Customer."No.")
            {
            }
            column(Name_; Customer.Name)
            {
            }
            // column(Status_; Customer.Status)
            // {
            // }//TODO
            column(Intake_; Customer.Intake)
            {
            }
            // column(IntakePeriod_; Customer."Intake Period")
            // {
            // }//TODO

            trigger OnAfterGetRecord()
            begin
                IntakeCode := '';
                IntakeCode1 := '';

                /* IF IntakeRec.GET("Intake Period") THEN
                    CurrReport.SKIP;

                IF "Intake Period" = 'JAN 2010' THEN
                    IntakeCode := 'JAN 10';
                IF "Intake Period" = 'JAN 2015' THEN
                    IntakeCode := 'JAN 15';
                IF "Intake Period" = 'JULY 2011' THEN
                    IntakeCode := 'JUL 11';
                IF "Intake Period" = 'JULY 2012' THEN
                    IntakeCode := 'JUL 12';
                IF "Intake Period" = 'JULY 2013' THEN
                    IntakeCode := 'JUL 13';
                IF "Intake Period" = 'JULY 2014' THEN
                    IntakeCode := 'JUL 14';
                IF "Intake Period" = 'JULY 2015' THEN
                    IntakeCode := 'JUL 15';
                IF "Intake Period" = 'JULY 2017' THEN
                    IntakeCode := 'JUL 17';
                IF "Intake Period" = 'JULY 2018' THEN
                    IntakeCode := 'JUL 18';
                IF "Intake Period" = 'JULY 2019' THEN
                    IntakeCode := 'JUL 19';
                IF "Intake Period" = 'JULY 2020' THEN
                    IntakeCode := 'JUL 20';
                IF "Intake Period" = 'JAN 2021' THEN
                    IntakeCode := 'JUL 21';

                Customer."Intake Period" := IntakeCode; *///TODO
                Customer.MODIFY;

                //Update Coure Registration
                CourReg.RESET;
                CourReg.SETRANGE("Student No.", Customer."No.");
                IF CourReg.FIND('-') THEN BEGIN
                    REPEAT
                        IntakeCode1 := '';

                        IF (CourReg."Intake Code" <> '') THEN BEGIN
                            IF NOT IntakeRec.GET(CourReg."Intake Code") THEN BEGIN
                                IF CourReg."Intake Code" = 'JAN 2010' THEN
                                    IntakeCode1 := 'JAN 10';
                                IF CourReg."Intake Code" = 'JAN 2015' THEN
                                    IntakeCode1 := 'JAN 15';
                                IF CourReg."Intake Code" = 'JULY 2011' THEN
                                    IntakeCode1 := 'JUL 11';
                                IF CourReg."Intake Code" = 'JULY 2012' THEN
                                    IntakeCode1 := 'JUL 12';
                                IF CourReg."Intake Code" = 'JULY 2013' THEN
                                    IntakeCode1 := 'JUL 13';
                                IF CourReg."Intake Code" = 'JULY 2014' THEN
                                    IntakeCode1 := 'JUL 14';
                                IF CourReg."Intake Code" = 'JULY 2015' THEN
                                    IntakeCode1 := 'JUL 15';
                                IF CourReg."Intake Code" = 'JULY 2017' THEN
                                    IntakeCode1 := 'JUL 17';
                                IF CourReg."Intake Code" = 'JULY 2018' THEN
                                    IntakeCode1 := 'JUL 18';
                                IF CourReg."Intake Code" = 'JULY 2019' THEN
                                    IntakeCode1 := 'JUL 19';
                                IF CourReg."Intake Code" = 'JULY 2020' THEN
                                    IntakeCode := 'JUL 20';
                                IF CourReg."Intake Code" = 'JAN 2021' THEN
                                    IntakeCode1 := 'JUL 21';

                                CourReg."Intake Code" := IntakeCode1;
                                CourReg.MODIFY;

                            END;
                        END;
                    UNTIL CourReg.NEXT = 0;
                END;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Process Complete');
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
        ERROR('You are not allowed to run this report');
    end;

    var
        CourReg: Record "Course Registration";
        IntakeRec: Record Intake;
        IntakeCode: Code[10];
        IntakeCode1: Code[10];
}

