page 51523036 "Course Registration List"
{
    AutoSplitKey = false;
    Caption = 'Course Registration';
    PageType = ListPart;
    ApplicationArea = All;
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
                field(Programme; Rec.Programme)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field("Register for"; Rec."Register for")
                {
                }
                field(Campus; Rec.Campus)
                {
                    Editable = false;
                }
                field("Intake Code"; Rec."Intake Code")
                {
                    Editable = false;
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Penalized; Rec.Penalized)
                {
                }
                field("Exemption Code"; Rec."Exemption Code")
                {
                }
                field("Registration Date"; Rec."Registration Date")
                {
                }
                field("Student Type"; Rec."Student Type")
                {
                    Editable = false;
                }
                field("Settlement Type"; Rec."Settlement Type")
                {
                }
                field("Units Taken"; Rec."Units Taken")
                {
                }
                field("UnKnown Taken Units"; Rec."UnKnown Taken Units")
                {
                }
                field("Pre Paid"; Rec."Pre Paid")
                {
                }
                field(Registered; Rec.Registered)
                {
                }
                field(Transfered; Rec.Transfered)
                {
                }
                field("Admission No."; Rec."Admission No.")
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("Total Billed"; Rec."Total Billed")
                {
                }
                field(Stopped; Rec.Reversed)
                {
                }
                field("Sem Score"; Rec."Sem Score")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Total Paid1"; Rec."Total Paid1")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(BalanceTotal; Rec.BalanceTotal)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Course Reg F&unctions")
            {
                Caption = 'Course Reg F&unctions';
                Image = "Action";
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
                                ERROR('Please note that you dont have rights to print an exemption letter!'); *///todo
                        END ELSE BEGIN
                            ERROR('Please note that you dont have rights to print an exemption letter!');
                        END;
                        Cust.RESET;
                        Cust.SETFILTER(Cust."No.", Rec."Student No.");
                        Cust.SETFILTER("Programme Filter", Rec.Programme);
                        IF Cust.FIND('-') THEN
                            REPORT.RUN(51523104, TRUE, TRUE, Cust);
                        //Renamed 50120 to 51523104 ken nganga
                    end;
                }
                separator(" ")
                {
                }
                action("Undo Deleted Reg.")
                {
                    Caption = 'Undo Deleted Reg.';
                    Image = Undo;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*
                          Creg2.RESET;
                          Creg2.SETRANGE(Creg2."Student No.","Student No.");
                          IF Creg2.FIND('-') THEN BEGIN
                          REPEAT
                          Creg.RESET;
                          Creg.SETRANGE(Creg."Student No.",Creg2."Student No.");
                          Creg.SETRANGE(Creg."Reg. Transacton ID",Creg2."Reg. Transacton ID");
                          IF NOT Creg.FIND('-') THEN BEGIN
                          INIT;
                          "Reg. Transacton ID":=Creg2."Reg. Transacton ID";
                          "Student No.":=Creg2."Student No.";
                          Programme :=Creg2.Programme;
                          Semester:=Creg2.Semester;
                          Stage :=Creg2.Stage;
                          "Register for" :=Creg2."Register for";
                          Posted  :=Creg2. Posted;
                        "Settlement Type":=Creg2."Settlement Type";
                        "Registration Date":=Creg2."Registration Date";
                        "User ID" :=Creg2."User ID";
                        "Intake Code":=Creg2."Intake Code";
                        "Admission No.":=Creg2."Admission No.";
                         "Student Type":=Creg2."Student Type";
                        INSERT;
                        END;
                        UNTIL Creg2.NEXT=0;
                        END;*/


                        StudCharges.RESET;
                        StudCharges.SETFILTER(StudCharges."Student No.", Rec."Student No.");
                        IF StudCharges.FIND('-') THEN
                            REPORT.RUN(60076, TRUE, TRUE, StudCharges);

                    end;
                }
            }
            action("Student Units")
            {
                Caption = 'Student Units';
                Image = BOMRegisters;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Student Units";
                RunPageLink = "Reg. Transacton ID" = FIELD("Reg. Transacton ID"),
                              "Student No." = FIELD("Student No."),
                              Semester = FIELD(Semester),
                              Programme = FIELD(Programme),
                              Stage = FIELD(Stage);
            }
            action("Unposted Charges")
            {
                Caption = 'Unposted Charges';
                Image = PaymentForecast;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Student Charges";
                RunPageLink = "Student No." = FIELD("Student No.");
            }
            action(Receipt)
            {
                Caption = 'Receipt';
                Image = ReceiptLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page Receipt;
                RunPageLink = "Student No." = FIELD("Student No.");
            }
            action("Posted Charges")
            {
                Caption = 'Posted Charges';
                Image = Payment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Student Posted Charges";
                RunPageLink = "Customer No." = FIELD("Student No."),
                              Amount = FILTER(> 0);
            }
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                group("Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = ItemAvailability;
                }
            }
        }
    }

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


        /*
        IF "Attending Classes" = TRUE THEN
        ERROR('Transaction once posted cannot be modified.');
        
        IF Rec.Posted = TRUE THEN
        ERROR('Transaction once posted cannot be modified.');
        */

    end;

    var
        Reversing: Boolean;
        StudCharges: Record "Student Charges";
        Cust: Record Customer;
        Prog: Record Programme;
        UserSetup: Record "User Setup";
        Creg2: Record "Course Registration2";
        Creg: Record "Course Registration";
}

