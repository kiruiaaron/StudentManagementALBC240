
page 51523279 "Student Balance List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Course Registration";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Reg. Transacton ID"; Rec."Reg. Transacton ID")
                {
                }
                field("Student No."; Rec."Student No.")
                {
                }
                field(Names; studnames)
                {
                }
                field(Contacts; Contact)
                {
                }
                field("ID Number"; idno)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Campus; Rec.Campus)
                {
                    Visible = true;
                }
                field("Intake Code"; Rec."Intake Code")
                {
                    Visible = true;
                }
                field(Stage; Rec.Stage)
                {
                    Visible = true;
                }
                field(Penalized; Rec.Penalized)
                {
                    Visible = true;
                }
                field("Exemption Code"; Rec."Exemption Code")
                {
                    Visible = true;
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    Visible = true;
                }
                field("Student Type"; Rec."Student Type")
                {
                    Visible = true;
                }
                field("Units Taken"; Rec."Units Taken")
                {
                    Visible = true;
                }
                field(Posted; Rec.Posted)
                {
                    Visible = true;
                }
                field("Total Billed"; Rec."Total Billed")
                {
                    Visible = true;
                }
                field("User ID"; Rec."User ID")
                {
                    Visible = true;
                }
                field("Total Paid1"; Rec."Total Paid1")
                {
                    Visible = true;
                }
                field(BalanceTotal; Rec.BalanceTotal)
                {
                    Visible = true;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Registration)
            {
                Caption = 'Registration';
                // separator()
                // {
                // }//TODO
                action("Exemption Letter")
                {
                    Caption = 'Exemption Letter';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        IF UserSetup.GET(USERID) THEN BEGIN
                            /* IF UserSetup."Allow Exemption Leter Printing" = FALSE THEN
                                ERROR('Please note that you dont have rights to print an exemption letter!'); *///TODO
                        END ELSE BEGIN
                            ERROR('Please note that you dont have rights to print an exemption letter!');
                        END;
                        Cust.RESET;
                        Cust.SETFILTER(Cust."No.", Rec."Student No.");
                        Cust.SETFILTER("Programme Filter", Rec.Programme);
                        IF Cust.FIND('-') THEN
                            REPORT.RUN(50120, TRUE, TRUE, Cust);
                    end;
                }
                // separator()
                // {
                // }//TODO
                action("Undo Deleted Reg.")
                {
                    Caption = 'Undo Deleted Reg.';
                    Image = Undo;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        Creg2.RESET;
                        Creg2.SETRANGE(Creg2."Student No.", Rec."Student No.");
                        IF Creg2.FIND('-') THEN BEGIN
                            REPEAT
                                Creg.RESET;
                                Creg.SETRANGE(Creg."Student No.", Creg2."Student No.");
                                Creg.SETRANGE(Creg."Reg. Transacton ID", Creg2."Reg. Transacton ID");
                                IF NOT Creg.FIND('-') THEN BEGIN
                                    Rec.INIT;
                                    Rec."Reg. Transacton ID" := Creg2."Reg. Transacton ID";
                                    Rec."Student No." := Creg2."Student No.";
                                    Rec.Programme := Creg2.Programme;
                                    Rec.Semester := Creg2.Semester;
                                    Rec.Stage := Creg2.Stage;
                                    Rec."Register for" := Creg2."Register for";
                                    Rec.Posted := Creg2.Posted;
                                    Rec."Settlement Type" := Creg2."Settlement Type";
                                    Rec."Registration Date" := Creg2."Registration Date";
                                    Rec."User ID" := Creg2."User ID";
                                    Rec."Intake Code" := Creg2."Intake Code";
                                    Rec."Admission No." := Creg2."Admission No.";
                                    Rec."Student Type" := Creg2."Student Type";
                                    Rec.INSERT;
                                END;
                            UNTIL Creg2.NEXT = 0;
                        END;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Cust.RESET;
        Cust.SETFILTER(Cust."No.", Rec."Student No.");
        IF Cust.FIND('-') THEN
            studnames := Cust.Name;
        Contact := Cust."Phone No.";
        //TODO  idno := Cust."ID No";
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        IF Rec."Attending Classes" = TRUE THEN
            ERROR('Transaction once posted cannot be modified.');

        IF Rec.Posted = TRUE THEN
            ERROR('Transaction once posted cannot be modified.');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF Reversing = TRUE THEN BEGIN
            Reversing := FALSE;
            EXIT;
        END;
    end;

    var
        Reversing: Boolean;
        StudCharges: Record "Student Charges";
        Cust: Record Customer;
        Prog: Record Programme;
        UserSetup: Record "User Setup";
        Creg2: Record "Course Registration2";
        Creg: Record "Course Registration";
        studnames: Code[50];
        Contact: Text;
        idno: Code[30];
}

