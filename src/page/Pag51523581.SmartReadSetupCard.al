

page 51523581 "Smart Read Setup Card"
{
    PageType = Card;
    SourceTable = "Smart Read Setup";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field("Allow Entrance From"; Rec."Allow Entrance From")
                {
                }
                field("Allow Entrance To"; Rec."Allow Entrance To")
                {
                }
                field("Created By"; Rec."Created By")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Percentage of Billed Amount"; Rec."Percentage of Billed Amount")
                {
                }
                field("Programme Filter"; Rec."Programme Filter")
                {
                }
                field(Messsage; Rec.Messsage)
                {
                }
                field("Schedule Message"; Rec."Schedule Message")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Suspend All Accounts")
            {
                Image = Pause;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    CardRegisterRec: Record "Card Register";
                    CountSuspended: Integer;
                begin
                    IF CONFIRM('Are you sure you want to suspend all accounts?') THEN BEGIN
                        CardRegisterRec.RESET;
                        CardRegisterRec.SETRANGE("Account Status", TRUE);
                        IF CardRegisterRec.FINDFIRST THEN
                            REPEAT
                                CardRegisterRec."Account Status" := FALSE;
                                CardRegisterRec.Sync := TRUE;
                                CardRegisterRec.SynU := TRUE;

                                CardRegisterRec.MODIFY(TRUE);
                                CountSuspended += 1;
                            UNTIL CardRegisterRec.NEXT = 0;
                        MESSAGE('%1 records modified', CountSuspended)
                    END;
                end;
            }
            action("Send Email To Students")
            {

                trigger OnAction()
                begin

                    //MailCu.SendMail(CardRegisterRec.Email,'System Auto-Generated Message: Tution Fee Payments Reminder ','Automated',CardRegisterRec."Account Name",activateMailMessage);
                end;
            }
        }
    }

    var
        //todo MailCu: Codeunit "412";
        activateMailMessage: Label '<p style="font-family:Verdana,Arial;font-size:10pt">Your student account has been activated ,incase you encounter any challenge, do not hesistate to contact us  via <b>  esupport@kcau.ac.ke  </b> <p>';
}

