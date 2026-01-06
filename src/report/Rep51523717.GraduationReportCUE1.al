report 51523717 "Graduation Report-CUE 1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Graduation Report-CUE 1.rdlc';

    dataset
    {
        dataitem(DataItem1;Customer)
        {
            DataItemTableView = WHERE("Customer Type"=CONST(Student),
                                      "Cleared for Graduation"=CONST(true));
            RequestFilterFields = "No.","Programme Filter","Graduation Period";
            column(USERID;USERID)
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(CompName;CompInf.Name)
            {
            }
            column(CompLogo;CompInf.Picture)
            {
            }
            column(Customer_Customer__No__;"No.")
            {
            }
            column("Count";RCount)
            {
            }
            column(Name;Name)
            {
            }
            column(Gender_Customer;CBSLGender)
            {
            }
            column(UnitsDone;Creg."Programe Units Done")
            {
            }
            column(Exempted;Creg."Programe Units Exempted")
            {
            }
            column(TotalUnits;Creg."Programe Units Exempted"+Creg."Programe Units Done")
            {
            }
            column(Surname;sname)
            {
            }
            column(OtherName;othernames)
            {
            }
            column(GradPeriod_;"Graduation Period" +' Graduation')
            {
            }
            column(PhoneNo_Customer;"Phone No.")
            {
            }
            column(EMail_Customer;"KCA Email")
            {
            }
            column(Balance_;Balance)
            {
            }
            column(Prog_Cleared;"Cleared Programme")
            {
            }
            column(Faculty_;Faculty)
            {
            }
            column(ID_No;"ID No.")
            {
            }
            column(Award;Award)
            {
            }

            trigger OnAfterGetRecord()
            begin

                IF GETFILTER("Programme Filter")<>"Cleared Programme" THEN CurrReport.SKIP;

                IF Prog.GET("Cleared Programme") THEN
                Faculty:=Prog.Faculty;

                Remark:='FAILED';
                TotalMarks:=0;
                TotalUnits:=0;
                TotalExemptions:=0;
                PassedUnits:=0;
                Grading.RESET;
                Grading.SETRANGE(Grading.Category,'DEGREE');
                Grading.SETRANGE(Grading.Failed,TRUE);
                IF Grading.FIND('+') THEN
                FailScore:=Grading."Up to";

                AverageScore:=0;
                Creg.RESET;
                Creg.SETRANGE(Creg."Student No.","No.");
                Creg.SETFILTER(Creg.Programme,GETFILTER("Programme Filter"));
                IF Creg.FIND('-') THEN BEGIN
                Creg.CALCFIELDS(Creg."Programme Average");
                Creg.CALCFIELDS(Creg."Programe Units Done");
                Creg.CALCFIELDS(Creg."Programe Units Exempted");
                IF (Creg."Programme Average"<>0) AND (Creg."Programe Units Done"<>0) THEN
                AverageScore:=Creg."Programme Average"/Creg."Programe Units Done"
                END ELSE BEGIN
                CurrReport.SKIP;
                END;



                // Award
                Gradings.RESET;
                Gradings.SETRANGE(Gradings.Category,'DEGREE');
                LastGrade:='';
                LastRemark:='';
                LastScore:=0;
                IF Gradings.FIND('-') THEN BEGIN
                ExitDo:=FALSE;
                REPEAT
                IF AverageScore < LastScore THEN BEGIN
                IF ExitDo = FALSE THEN BEGIN
                ExitDo:=TRUE;
                Award:=LastGrade;
                //Remarks:=''//LastRemark;
                END;
                END;
                LastGrade:=Gradings.Grade;
                LastScore:=Gradings."Up to";
                IF Gradings.Failed = TRUE THEN
                LastRemark:=''//'Suplimentary'
                ELSE
                LastRemark:=''//Gradings.Remarks;

                UNTIL Gradings.NEXT = 0;
                END;


                //IF Remark<>'PASSED' THEN
                //CurrReport.SKIP
                //ELSE
                RCount:=RCount+1;
            end;

            trigger OnPreDataItem()
            begin
                IF GETFILTER("Programme Filter")='' THEN ERROR('Please select the Programme Filter');

                IF Prog.GET(GETFILTER("Programme Filter")) THEN
                "Min.GradUnits":=Prog."Minimum Graduation Units";

                CompInf.GET;
                CompInf.CALCFIELDS(Picture);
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
        Cust: Record Customer;
        Grading: Record "Grading System Setup";
        StudUnits: Record "Student Units";
        FailScore: Decimal;
        PassedUnits: Integer;
        Remark: Text[150];
        RCount: Integer;
        TPassedUnits: Integer;
        TUnitsTaken: Integer;
        TotalMarks: Decimal;
        TotalUnits: Integer;
        TotalExemptions: Integer;
        "Min.GradUnits": Integer;
        Prog: Record Programme;
        Gradings: Record "Grading System Setup";
        LastGrade: Code[150];
        LastScore: Decimal;
        ExitDo: Boolean;
        MeanScore: Decimal;
        MeanGrade: Code[150];
        LastRemark: Text[200];
        Award: Code[150];
        Creg: Record "Course Registration";
        AverageScore: Decimal;
        App: Record "Admission Form Header";
        sname: Text[30];
        othernames: Text[30];
        CompInf: Record "Company Information";
        Faculty: Code[30];
}

