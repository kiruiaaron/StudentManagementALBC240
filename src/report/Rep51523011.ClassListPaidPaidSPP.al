

report 51523011 "Class List- Paid & Paid-SPP"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Class List- Paid & Paid-SPP.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Student No.")
                                WHERE(Posted = CONST(true),
                                      Reversed = CONST(false));
            RequestFilterFields = Programme, Campus, Stage, Semester, "Student Type", "Unit Filter";
            dataitem("Student Units"; "Student Units")
            {
                DataItemLink = "Student No." = FIELD("Student No."),
                               Unit = FIELD("Unit Filter"),
                               Programme = FIELD(Programme),
                               Semester = FIELD(Semester),
                               "Student Type" = FIELD("Student Type");
                DataItemTableView = SORTING(Programme, Stage, Unit, "Reg. Transacton ID", "Student No.", Semester)
                                    ORDER(Ascending)
                                    WHERE(Taken = CONST(true));
                column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
                {
                }
                column(COMPANYNAME; COMPANYNAME)
                {
                }
                column(CurrReport_PAGENO; CurrReport.PAGENO)
                {
                }
                column(ReportTitle_; ReportTitle)
                {
                }
                column(USERID; USERID)
                {
                }
                column(SName_; SName)
                {
                }
                column(Hesabu_; Hesabu)
                {
                }
                column(GDate_; GDate)
                {
                }
                column(GDescription_; GDescription)
                {
                }
                column(Prog_; "Student Units".Programme)
                {
                }
                column(Semester_; "Student Units".Semester)
                {
                }
                column(StudentNo_; "Student Units"."Student No.")
                {
                }
                column(Stage_; "Student Units".Stage)
                {
                }
                column(StudentType_; "Student Units"."Student Type")
                {
                }
                column(Campus_; "Student Units".Campus)
                {
                }
                column(Unit_CourseRegistration; "Student Units".Unit)
                {
                }

                trigger OnPreDataItem()
                begin


                    "Student Units"."Programme Filter" := "Course Registration".GETFILTER("Course Registration".Programme);
                    "Student Units"."Stage Filter" := "Course Registration".GETFILTER("Course Registration"."Stage Filter");
                    "Student Units".SETFILTER("Student Units".Unit, "Student Units".GETFILTER("Student Units"."Unit Filter"));
                    "Student Units".SETFILTER("Student Units".Semester, "Course Registration".GETFILTER("Course Registration".Semester));
                    "Student Units".SETFILTER("Student Units"."Student Type", "Course Registration".GETFILTER("Course Registration"."Student Type"));
                    "Student Units".SETFILTER("Student Units".Unit, "Course Registration".GETFILTER("Course Registration"."Unit Filter"));
                    IF "Student Units".FIND('-') THEN
                        Hesabu := Hesabu + 1;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    "Course Registration".Campus := Cust."Global Dimension 1 Code";
                    "Course Registration".MODIFY;
                END;

                RecHeader.RESET;
                RecHeader.SETRANGE(RecHeader."Student No.", "Course Registration"."Student No.");
                IF RecHeader.FIND('-') THEN BEGIN
                    "Course Registration"."Fee Payment Date" := RecHeader.Date;
                    "Course Registration".MODIFY;
                END;



                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    Cust.CALCFIELDS(Cust.Balance);
                    SName := Cust.Name;
                    CustBal := Cust.Balance;
                END ELSE BEGIN
                    SName := '';
                END;
                "Course Registration".CALCFIELDS("Course Registration"."Total Paid1");
                "Course Registration".CALCFIELDS("Course Registration"."Total Billed");

                IF ("Course Registration"."Pre Paid" = TRUE) OR (Cust."Allow Class" = TRUE)
                OR ("Course Registration"."Total Billed" - CustBal > 1000) THEN BEGIN
                    Hesabu := Hesabu
                END ELSE BEGIN
                    //IF "Course Registration"."Total Billed"-CustBal>1000  THEN
                    //   Hesabu:=Hesabu
                    //  ELSE
                    CurrReport.SKIP;
                END;



                IF ClassLimit = 0 THEN
                    ClassLimit := 100;

                IF Hesabu < ClassLimit THEN Class := 'A';
                IF (Hesabu > ClassLimit) AND (Hesabu < (ClassLimit * 2)) THEN Class := 'B';
                IF (Hesabu > (ClassLimit * 2)) AND (Hesabu < (ClassLimit * 3)) THEN Class := 'C';
                IF (Hesabu > (ClassLimit * 3)) AND (Hesabu < (ClassLimit * 4)) THEN Class := 'D';
                IF (Hesabu > (ClassLimit * 4)) AND (Hesabu < (ClassLimit * 5)) THEN Class := 'E';
                IF (Hesabu > (ClassLimit * 5)) AND (Hesabu < (ClassLimit * 6)) THEN Class := 'F';
                IF (Hesabu > (ClassLimit * 6)) AND (Hesabu < (ClassLimit * 7)) THEN Class := 'G';

                IF Hesabu = ClassLimit + 1 THEN CurrReport.NEWPAGE;
                IF Hesabu = (ClassLimit * 2) + 1 THEN CurrReport.NEWPAGE;
                IF Hesabu = (ClassLimit * 3) + 1 THEN CurrReport.NEWPAGE;
                IF Hesabu = (ClassLimit * 4) + 1 THEN CurrReport.NEWPAGE;
                IF Hesabu = (ClassLimit * 5) + 1 THEN CurrReport.NEWPAGE;
                IF Hesabu = (ClassLimit * 6) + 1 THEN CurrReport.NEWPAGE;

                IF ProgRec.GET("Course Registration".Programme) THEN
                    GDescription := ProgRec.Description;
            end;

            trigger OnPostDataItem()
            begin
                Campus := "Course Registration".GETFILTER("Course Registration".Campus);
                //"Course Registration".SETFILTER("Course Registration".Semester,ProgramStages.GETFILTER(ProgramStages."Semester Filter"));
                //"Course Registration".SETFILTER("Course Registration"."Registration Date",
                //ProgramStages.GETFILTER(ProgramStages."Date Filter"));
                //"Course Registration".SETFILTER("Course Registration".Status,ProgramStages.GETFILTER(ProgramStages.Status));
                Stage := "Course Registration".GETFILTER("Course Registration".Stage);
                StudType := "Course Registration".GETFILTER("Course Registration"."Student Type");
            end;

            trigger OnPreDataItem()
            begin
                "Course Registration".SETCURRENTKEY("Course Registration"."Fee Payment Date");
                LastFieldNo := FIELDNO("Student Type");
                Hesabu := 0;
                GDate := FORMAT(TODAY);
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
        /*IF RepBuff.FIND('-') THEN
         RepBuff.DELETEALL;
         */

    end;

    var
        TotalIncome: Decimal;
        TotalReg: Integer;
        Cust: Record Customer;
        SName: Text[200];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Hesabu: Integer;
        Stage: Text[30];
        StudType: Text[30];
        ProgramStages: Record "Programme Stages";
        "Code": Code[10];
        Description: Text[30];
        Campus: Text[30];
        CustBal: Decimal;
        custledger: Record "Cust. Ledger Entry";
        Studcharge: Record "Student Charges";
        GDate: Text;
        GDescription: Text;
        ProgRec: Record Programme;
        ReportTitle: Label 'Class List Paid';
        Class: Code[10];
        ClassLimit: Integer;
        RecHeader: Record Receipt;
}

