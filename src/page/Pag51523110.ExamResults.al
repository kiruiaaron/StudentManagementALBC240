
page 51523110 "Exam Results"
{
    PageType = ListPart;
    SourceTable = "Exam Results";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Programme; Rec.Programme)
                {
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Unit; Rec.Unit)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Score; Rec.Score)
                {
                    Editable = false;
                }
                field(Exam; Rec.Exam)
                {
                }
                field("Reg. Transaction ID"; Rec."Reg. Transaction ID")
                {
                }
                field(Contribution; Rec.Contribution)
                {
                }
                field(ExamType; Rec.ExamType)
                {
                }
                field(UserID; UserID)
                {
                }
                field("Last Edited By"; Rec."Last Edited By")
                {
                }
                field("Last Edited On"; Rec."Last Edited On")
                {
                }
                field("Project Unit"; Rec."Project Unit")
                {
                }
                field(Cancelled; Rec.Cancelled)
                {
                }
                field("Cancelled On"; Rec."Cancelled On")
                {
                }
                field("Cancelled By"; Rec."Cancelled By")
                {
                }
                field(Comments; Rec.Comments)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Cancel Marks")
            {
                Caption = 'Cancel Marks';
                Image = Cancel;
                Promoted = true;

                trigger OnAction()
                begin

                    IF UserRec.GET(DATABASE.USERID) THEN BEGIN
                       /*  IF UserRec."Allow Marks Cancellation" = TRUE THEN BEGIN
                            IF CONFIRM('Do you really want to Cancel the selected Marks?') THEN BEGIN
                                Rec.TESTFIELD(Cancelled, FALSE);
                                Rec.TESTFIELD(Submitted, FALSE);
                                //TESTFIELD(Comments);
                                Rec.Cancelled := TRUE;
                                Rec."Cancelled On" := TODAY;
                                Rec."Cancelled By" := UserID;
                                Rec.MODIFY;
                            END;
                        END ELSE BEGIN
                            ERROR('Please note that you dont have the rights to Cancel the marks, Contact the system administrator');
                        END; *///TODO
                    END ELSE BEGIN
                        ERROR('Please note that you dont have the rights to Cancel the marks, Contact the system administrator');
                    END;
                end;
            }
            // separator()
            // {
            // }
            action("Undo Cancel")
            {
                Caption = 'Undo Cancel';
                Image = Undo;
                Promoted = true;

                trigger OnAction()
                begin

                    IF UserRec.GET(DATABASE.USERID) THEN BEGIN
                        /* IF UserRec."Allow Marks Cancellation" = TRUE THEN BEGIN
                            REC.TESTFIELD(Cancelled, TRUE);
                            IF CONFIRM('Do you really want to Undo the Canceled the selected Marks?') THEN BEGIN
                                Rec.Cancelled := FALSE;
                                Rec."Cancelled On" := TODAY;
                                Rec."Cancelled By" := UserID;
                                Rec.MODIFY;
                            END;
                        END ELSE BEGIN
                            ERROR('Please note that you dont have the rights to Cancel the marks, Contact the system administrator');
                        END; *///TODO
                    END ELSE BEGIN
                        ERROR('Please note that you dont have the rights to Cancel the marks, Contact the system administrator');
                    END;
                end;
            }
        }
    }

    var
        UserRec: Record "User Setup";
}

