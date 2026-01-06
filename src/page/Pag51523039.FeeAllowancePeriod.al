page 51523039 "Fee Allowance Period"
{
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Students Class Allowed Period";
    SourceTableView = WHERE(Posted = CONST(false));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Code; Rec.Code)
                {
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                }
                field("Student No"; Rec."Student No")
                {

                    trigger OnValidate()
                    begin
                        Rec.CALCFIELDS("Smart Card No.");
                    end;
                }
                field("Smart Card No."; Rec."Smart Card No.")
                {
                    Editable = false;
                }
                field("Allow From"; Rec."Allow From")
                {
                }
                field("Allow To"; Rec."Allow To")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(POST)
            {
                Caption = 'POST';
                Image = PostDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.TESTFIELD("Student No");
                    Rec.TESTFIELD("Allow From");
                    Rec.TESTFIELD("Allow To");
                    // TESTFIELD("Smart Card No.");
                    Rec.TESTFIELD(Remarks);
                    IF Rec."Allow To" < Rec."Allow From" THEN ERROR('Invalid Period Please Check the Allowed Dates');

                    IF CONFIRM('Do you really want to Post the Class Allowance?') THEN BEGIN
                        IF Cust.GET(Rec."Student No") THEN BEGIN
                            Cust.VALIDATE("Allow Entrance From", Rec."Allow From");
                            Cust.VALIDATE("Allow Entrance To", Rec."Allow To");
                            Cust.SmartRead := 'Y';
                            Cust.CALCFIELDS(Cust.Balance);
                            Rec."Fee Balance" := Cust.Balance;
                            Cust.MODIFY;
                        END;
                        Rec.Posted := TRUE;
                        Rec."Posted By" := USERID;
                        Rec."Posting Date" := TODAY;

                        Rec.MODIFY;
                    END;
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Date := TODAY;
    end;

    var
        Cust: Record Customer;
}

