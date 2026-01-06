

report 51523200 "Smart Read Update"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Smart Read Update.rdlc';

    dataset
    {
        dataitem("Smart Read Setup"; "Smart Read Setup")
        {
            DataItemTableView = WHERE(Active = FILTER(true));

            trigger OnAfterGetRecord()
            begin
                SRead.RESET;
                SRead.SETRANGE(Active, TRUE);
                IF SRead.FIND('-') THEN BEGIN
                    REPEAT
                        IF (SRead.Active = TRUE) THEN BEGIN
                            CourseReg.RESET;
                            //CourseReg.SETRANGE("Student No.",'22/01529');
                            CourseReg.SETRANGE(Semester, Semester);
                            IF "Programme Filter" <> '' THEN
                                CourseReg.SETFILTER(Programme, "Programme Filter");
                            IF CourseReg.FIND('-') THEN BEGIN
                                //  ERROR('');
                                REPEAT
                                    // Confirm course registration is in order against all odds
                                    IF (CourseReg.Posted = TRUE) THEN BEGIN
                                        //Calculate the student cumulative balance
                                        IF Cust.GET(CourseReg."Student No.") THEN BEGIN
                                            CourseReg.CALCFIELDS("Total Billed", "Total Paid1", "Units Taken", Balance, BalanceTotal, "Smart Card Total Billed");
                                            Cust.CALCFIELDS(Balance, "Balance (LCY)");
                                        END;
                                        //Check billing amount is calculated
                                        //MESSAGE('%',CourseReg."Smart Card Total Billed");
                                        IF (CourseReg."Smart Card Total Billed" = 0) THEN BEGIN
                                            Activate := FALSE;
                                        END
                                        ELSE BEGIN
                                            //CHECKLICENSEFILE billing is greater than zero
                                            IF (CourseReg."Smart Card Total Billed" > 0) THEN BEGIN

                                                IF (Cust."Balance (LCY)" > 0) AND (Cust."Balance (LCY)" <= CourseReg."Smart Card Total Billed") THEN BEGIN
                                                    payments := Cust."Balance (LCY)" - CourseReg."Smart Card Total Billed";
                                                    payments := payments * -1;
                                                    percPayments := payments / CourseReg."Smart Card Total Billed";

                                                    IF (percPayments < "Percentage of Billed Amount") THEN BEGIN
                                                        //Deactiveate account
                                                        Activate := FALSE;
                                                    END
                                                    ELSE BEGIN
                                                        Activate := TRUE;
                                                    END
                                                END
                                                ELSE BEGIN
                                                    //Suspend if cumulative balance exceeds current semester billing
                                                    //But before that confirm not an overpayment

                                                    IF Cust."Balance (LCY)" < 0 THEN BEGIN
                                                        Activate := TRUE
                                                    END
                                                    ELSE BEGIN
                                                        //Also confirm if customer has minimum allowable balance
                                                        IF (Cust."Balance (LCY)" <= 999) THEN BEGIN
                                                            Activate := TRUE;
                                                        END
                                                        ELSE BEGIN

                                                            Activate := FALSE;
                                                        END;
                                                    END

                                                END
                                            END;

                                        END;

                                    END
                                    ELSE
                                        IF (CourseReg.Posted = FALSE) THEN BEGIN
                                            Activate := FALSE;

                                        END;
                                    //    MESSAGE('%1',Activate) ;
                                    //Start broadcast of email message from setup
                                    // IF Activate=FALSE THEN
                                    //BEGIN
                                    //  MESSAGE('%1',SRead."Schedule Message") ;
                                    IF (SRead."Schedule Message" = TRUE) THEN BEGIN
                                        CardRegisterRec.RESET;
                                        CardRegisterRec.SETRANGE("Account Number", CourseReg."Student No.");
                                        IF CardRegisterRec.FINDFIRST THEN BEGIN
                                            MessageF := '<p style="font-family:Verdana,Arial;font-size:10pt">';
                                            MessageF := MessageF + SRead.Messsage;
                                            MessageF := MessageF + ' .Do not hesistate to contact us  via <b>  billing@kcau.ac.ke  </b> <p>';
                                            //TODO MailCu.SendMail(CardRegisterRec.Email, 'System Auto-Generated Message', 'Automated Reminder', CardRegisterRec."Account Name", MessageF);
                                        END;
                                    END;
                                    // END;

                                    IF Activate = FALSE THEN BEGIN

                                        ///Process class allowed logins from student finance
                                        IF CourseReg.Posted = TRUE THEN BEGIN
                                            StudentsClassAllowedPeriodRec.RESET;
                                            StudentsClassAllowedPeriodRec.SETRANGE("Student No", CourseReg."Student No.");
                                            StudentsClassAllowedPeriodRec.SETRANGE(StudentsClassAllowedPeriodRec."Allow From", "Smart Read Setup"."Allow Entrance From", "Smart Read Setup"."Allow Entrance To");
                                            IF StudentsClassAllowedPeriodRec.FINDLAST THEN BEGIN

                                                IF StudentsClassAllowedPeriodRec."Allow To" < TODAY THEN BEGIN
                                                    //  MESSAGE('Date less today %1',StudentsClassAllowedPeriodRec."Allow To");

                                                    // MESSAGE('Date less today');
                                                    Activate := FALSE;
                                                END
                                                ELSE BEGIN
                                                    IF StudentsClassAllowedPeriodRec."Posted By" = 'KCAU\NAVSERVICE' THEN BEGIN
                                                        Activate := FALSE;
                                                    END ELSE
                                                        //MESSAGE('User not nav');
                                                        //  MESSAGE('SUSPENDED NOT');
                                                        Activate := TRUE;
                                                END;

                                            END;

                                        END;
                                    END;
                                    // Update card register
                                    //MailCu.SendMail('developer@kcau.ac.ke','System Auto-Generated Message','Automated',CardRegisterRec."Account Name");
                                    IF Activate = FALSE THEN BEGIN
                                        CardStatus := TRUE;
                                    END ELSE BEGIN
                                        CardStatus := FALSE;
                                    END;
                                    CardRegisterRec.RESET;
                                    CardRegisterRec.SETRANGE("Account Number", CourseReg."Student No.");
                                    CardRegisterRec.SETRANGE("Account Status", CardStatus);
                                    IF CardRegisterRec.FINDFIRST THEN BEGIN

                                        IF Activate = FALSE THEN BEGIN

                                            //MESSAGE('%1',CardRegisterRec."Account Number");
                                            CardRegisterRec."Account Status" := FALSE;
                                            CardRegisterRec.SynU := TRUE;
                                            CardRegisterRec.Sync := TRUE;
                                            CardRegisterRec.SearchAcc := FALSE;
                                            CardRegisterRec.syncGateControl := FALSE;
                                            CardRegisterRec."Allow Voter" := FALSE;
                                            CardRegisterRec.MODIFY;
                                            //   MailCu.SendMail(CardRegisterRec.Email,'System Auto-Generated Message','Automated',CardRegisterRec."Account Name",suspendMailMessage);
                                        END ELSE
                                            //MESSAGE('%1 No need');
                                            CardRegisterRec."Account Status" := TRUE;
                                        CardRegisterRec.SynU := TRUE;
                                        CardRegisterRec.Sync := TRUE;
                                        CardRegisterRec.SearchAcc := FALSE;
                                        CardRegisterRec.syncGateControl := FALSE;
                                        CardRegisterRec."Allow Voter" := FALSE;
                                        CardRegisterRec.MODIFY;
                                        // MailCu.SendMail(CardRegisterRec.Email,'System Auto-Generated Message','Automated',CardRegisterRec."Account Name",activateMailMessage);
                                    END;
                                // MESSAGE('%1 No need 2');
                                //End processing here


                                UNTIL CourseReg.NEXT = 0;
                            END;
                        END;
                    UNTIL SRead.NEXT = 0;
                END;

                //Deactivate all email schedules
                SRead.RESET;
                SRead.SETRANGE(Active, TRUE);
                IF SRead.FIND('-') THEN BEGIN
                    REPEAT
                        SRead."Schedule Message" := FALSE;
                        SRead.MODIFY;
                    UNTIL SRead.NEXT = 0;
                END;
            end;

            trigger OnPreDataItem()
            begin

                //jobQueRegister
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
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\PORTAL']) THEN
            ERROR('Kindly note you are not allowed to run this report');
    end;

    var
        SRead: Record 51523311;
        CourseReg: Record "Course Registration";
        Cust: Record Customer;
        StudentsClassAllowedPeriodRec: Record "Students Class Allowed Period";
        CardRegisterRec: Record "Card Register";
        Activate: Boolean;
        CardStatus: Boolean;
        //TODO MailCu: Codeunit "412";
        suspendMailMessage: Label '<p style="font-family:Verdana,Arial;font-size:10pt">Your student account has been suspended due to fee arrears  or you have no registration for this semester .Kindly contact student finance office via <b>  billing@kcau.ac.ke </b> to avoid inconviniences.<br> Mpesa Paybill  : <b> 30078</b><br><p>';
        activateMailMessage: Label '<p style="font-family:Verdana,Arial;font-size:10pt">Your student account has been activated ,incase you encounter any challenge, do not hesistate to contact us  via <b>  esupport@kcau.ac.ke  </b> <p>';
        payments: Decimal;
        percPayments: Decimal;
        jobQueRegister: Record 472;
        jobQue: Page 672;
        MessageF: Text;
        BroadCastMessage: Text;
}

