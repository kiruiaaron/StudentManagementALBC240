report 51523179 "Class List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Class List.rdlc';

    dataset
    {
        dataitem(DataItem1;"Course Registration")
        {
            DataItemTableView = SORTING("Student No.");
            RequestFilterFields = Programme,Campus,Stage,Semester,"Student Type","Unit Filter";
            dataitem(DataItem2;"Student Units")
            {
                DataItemLink = "Student No."=FIELD("Student No."),
                               Unit=FIELD("Unit Filter"),
                               Programme=FIELD(Programme),
                               Semester=FIELD(Semester),
                               "Student Type"=FIELD("Student Type");
                DataItemTableView = SORTING(Programme,Stage,Unit,"Reg. Transacton ID","Student No.",Semester)
                                    ORDER(Ascending)
                                    WHERE(Taken=CONST(true));
                column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
                {
                }
                column(COMPANYNAME;COMPANYNAME)
                {
                }
                column(CurrReport_PAGENO;CurrReport.PAGENO)
                {
                }
                column(ReportTitle_;ReportTitle)
                {
                }
                column(USERID;USERID)
                {
                }
                column(SName_;SName)
                {
                }
                column(Hesabu_;Hesabu)
                {
                }
                column(GDate_;GDate)
                {
                }
                column(GDescription_;GDescription)
                {
                }
                column(Contacts;Cont)
                {
                }
                column(Prog_;Programme)
                {
                }
                column(Semester_;Semester)
                {
                }
                column(StudentNo_;"Student No.")
                {
                }
                column(Stage_;Stage)
                {
                }
                column(StudentType_;"Student Type")
                {
                }
                column(Campus_;Campus)
                {
                }
                column(Unit_CourseRegistration;Unit)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    SETFILTER(Programme,CourseRegistration.GETFILTER(CourseRegistration.Programme));
                    SETFILTER(Stage,CourseRegistration.GETFILTER(CourseRegistration.Stage));
                    SETFILTER(Semester,CourseRegistration.GETFILTER(CourseRegistration.Semester));
                    SETFILTER("Campus Code",CourseRegistration.GETFILTER(CourseRegistration.Campus));
                    SETFILTER("Student Type",CourseRegistration.GETFILTER(CourseRegistration."Student Type"));
                    SETFILTER(Unit,CourseRegistration.GETFILTER(CourseRegistration."Unit Filter"));
                     Hesabu:=Hesabu+1;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                   IF Cust.GET(CourseRegistration."Student No.") THEN BEGIN
                   CourseRegistration.Campus:=Cust."Global Dimension 1 Code";
                   CourseRegistration.MODIFY;
                   END;
                
                IF Cust.GET(CourseRegistration."Student No.") THEN BEGIN
                //Cust.CALCFIELDS(Cust.Balance);
                SName:=Cust.Name;
                //CustBal:=Cust.Balance;
                END ELSE BEGIN
                SName:='';
                END;
                //"Course Registration".CALCFIELDS("Course Registration"."Total Paid1");
                //"Course Registration".CALCFIELDS("Course Registration"."Total Billed");
                CourseRegistration.CALCFIELDS(CourseRegistration."Units Taken" );
                
                /*IF (CourseRegistration."Pre Paid"=TRUE) OR (Cust."Allow Class" = TRUE)  THEN BEGIN
                Hesabu:=Hesabu
                END ELSE BEGIN
                 IF CourseRegistration."Total Billed"-CustBal>1000 THEN
                   Hesabu:=Hesabu
                  ELSE
                CurrReport.SKIP;
                END;*/
                
                 IF CourseRegistration."Units Taken" >= 1 THEN
                   Hesabu:=Hesabu
                  ELSE
                CurrReport.SKIP;
                
                
                IF ProgRec.GET(CourseRegistration.Programme) THEN
                  GDescription:=ProgRec.Description;
                
                
                Cust.RESET;
                Cust.SETFILTER("No.",CourseRegistration."Student No.");
                IF Cust.FIND('-') THEN
                  Cont:=Cust."Phone No.";

            end;

            trigger OnPostDataItem()
            begin
                Campus:=CourseRegistration.GETFILTER(CourseRegistration.Campus);
                //"Course Registration".SETFILTER("Course Registration".Semester,ProgramStages.GETFILTER(ProgramStages."Semester Filter"));
                //"Course Registration".SETFILTER("Course Registration"."Registration Date",
                //ProgramStages.GETFILTER(ProgramStages."Date Filter"));
                //"Course Registration".SETFILTER("Course Registration".Status,ProgramStages.GETFILTER(ProgramStages.Status));
                Stage:=CourseRegistration.GETFILTER(CourseRegistration.Stage);
                StudType:=CourseRegistration.GETFILTER(CourseRegistration."Student Type");
            end;

            trigger OnPreDataItem()
            begin
                Hesabu:=0;

                GDate:=FORMAT(TODAY);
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

    var
        TotalIncome: Decimal;
        TotalReg: Integer;
        Cust: Record Customer;
        SName: Text[200];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Hesabu: Integer;
        Stage: Text[30];
        StudType: Text[70];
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
        ReportTitle: Label 'Student List';
        Cont: Text;
        CourseRegistration: Record "Course Registration";
}

