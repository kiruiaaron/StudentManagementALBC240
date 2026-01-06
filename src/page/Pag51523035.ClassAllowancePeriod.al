page 51523035 "Class Allowance Period"
{
    CardPageID = "Fee Allowance Period";
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Students Class Allowed Period";
    SourceTableView = ORDER(Descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Student No"; Rec."Student No")
                {
                }
                field(Date; Rec.Date)
                {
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
                field(Posted; Rec.Posted)
                {
                }
                field("Posted By"; Rec."Posted By")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field("Smart Card No."; Rec."Smart Card No.")
                {
                }
                field("Fee Balance"; Rec."Fee Balance")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Post)
            {
                Caption = 'Post';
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
                            Cust."Allow Entrance From" := Rec."Allow From";
                            Cust."Allow Entrance To" := Rec."Allow To";
                            Cust.SmartRead := 'Y';
                            Cust.CALCFIELDS(Cust.Balance);
                            Rec."Fee Balance" := Cust.Balance;
                            Cust.MODIFY;
                        END;
                        Rec.Posted := TRUE;
                        Rec."Posted By" := USERID;
                        Rec."Posting Date" := TODAY;

                        REC.MODIFY;
                    END;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        //FILTERGROUP(0);
        //Rec.SETASCENDING(Date,FALSE);
        FirstDayOfYear := CALCDATE('<-CY>', TODAY);
        LastDayOfYear := CALCDATE('<CY>', TODAY);
        Rec.SETFILTER(Date, '%1..%2', FirstDayOfYear, LastDayOfYear);
    end;

    var
        Cust: Record Customer;
        Sem: Record Semester;
        FirstDayOfYear: Date;
        LastDayOfYear: Date;
}

