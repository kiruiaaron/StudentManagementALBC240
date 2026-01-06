

page 51523422 "ACA-Student Clearance (Active)"
{
    Caption = 'Student Clearance (Active)';
    CardPageID = "ACA-Clearance View Card Unedit";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ACA-Clearance";
    SourceTableView = WHERE("Clearance Status" = FILTER(Active));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Clearance Semester"; Rec."Clearance Semester")
                {
                }
                field("Clearance Academic Year"; Rec."Clearance Academic Year")
                {
                }
                field("Intake Code"; Rec."Intake Code")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Student)
            {
                Caption = 'Student';
                action(revClearance)
                {
                    Caption = 'Reverse Clearance';
                    Image = ReverseLines;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ClearLevela: Record "ACA-Clearance Level Codes";
                        ClearTemplates: Record "ACA-Clearance templates";
                        ClearDepTemplates: Record "ACA-Clearance Dept. Approvers";
                        ClearStandardApp: Record "ACA-Clearance Std Approvers";
                        cust: Record Customer;
                        ClearEntries: Record "ACA-Clearance Approval Entries";
                    begin
                        IF CONFIRM('Reverse the clearance process?', FALSE) = FALSE THEN ERROR('Cancelled!');
                        // Delete Clearance entries
                        clearEnt.RESET;
                        clearEnt.SETRANGE(clearEnt."Student ID", Rec."No.");
                        IF clearEnt.FIND('-') THEN clearEnt.DELETEALL;
                        IF cust.GET(Rec."No.") THEN BEGIN
                            //todo cust."Allow Tri Sem" := cust."Allow Tri Sem"::"0";
                            cust.MODIFY;
                        END;
                        CurrPage.UPDATE;
                    end;
                }
                action(printForm)
                {
                    Caption = 'Print Clearance Form';
                    Image = PrintVoucher;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        stud.RESET;
                        stud.SETRANGE(stud."No.", Rec."No.");
                        IF stud.FIND('+') THEN
                            REPORT.RUN(39006140, TRUE, FALSE, stud);
                    end;
                }
                action("Clearance Entries")
                {
                    Caption = 'Clearance Entries';
                    Image = Entries;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Page "Clearance Approval Entries";
                }
                action("Student ID Card")
                {
                    Caption = 'Student ID Card';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        stud.RESET;
                        stud.SETRANGE(stud."No.", Rec."No.");
                        IF stud.FIND('+') THEN
                            REPORT.RUN(39006250, TRUE, FALSE, stud);
                    end;
                }
            }
        }
        area(processing)
        {
            action("Mark As Alluminae")
            {
                Caption = 'Mark As Alluminae';
                Image = Status;

                trigger OnAction()
                begin
                    /*IF CONFIRM('Are you sure you want to mark this students as an alluminae?',TRUE) = TRUE THEN BEGIN
                    Status:=Status::Alluminae;
                   Rec.MODIFY;
                    END;*/

                end;
            }
        }
    }

    var
        clearEnt: Record "ACA-Clearance Approval Entries";
        PictureExists: Boolean;
        StudentPayments: Record "Student Payments";
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Receipt: Record Receipt;
        ReceiptItems: Record "Receipt Items";
        GenSetUp: Record "General Set-Up";
        StudentCharges2: Record "Student Charges";
        CourseReg: Record "Course Registration";
        CurrentBill: Decimal;
        GLEntry: Record "G/L Entry";
        CustLed: Record "Cust. Ledger Entry";
        BankLedg: Record "Bank Account Ledger Entry";
        DCustLedg: Record "Detailed Cust. Ledg. Entry";
        PDate: Date;
        DocNo: Code[20];
        VendLedg: Record 25;
        DVendLedg: Record 380;
        VATEntry: Record 254;
        CReg: Record "Course Registration";
        StudCharges: Record "Student Charges";
        CustLed2: Record "Cust. Ledger Entry";
        Receipt2: Record Receipt;
        Cont: Boolean;
        Cust: Record Customer;
        CustPostGroup: Record 92;
        window: Dialog;
        //TODO GLPosting: Codeunit 12;
        Receipts: Record Receipt;
        CustLedg: Record "Cust. Ledger Entry";
        DueDate: Date;
        Sems: Record Semester;
        ChangeLog: Record 405;
        CurrentBal: Decimal;
        Prog: Record Programme;
        "Settlement Type": Record "Settlement Type";
        AccPayment: Boolean;
        SettlementType: Code[20];
        CustL: Record "Cust. Ledger Entry";
        Stages3: Record "Programme Stages";
        Units3: Record "Units/Subjects";
        ExamsByStage3: Record Exams;
        ExamsByUnit3: Record "Exams By Units";
        Charges3: Record Charge;
        Receipt3: Record Receipt;
        stud: Record Customer;

    procedure GetSelectionFilter(): Code[80]
    var
        Cust: Record Customer;
        FirstCust: Code[30];
        LastCust: Code[30];
        SelectionFilter: Code[250];
        CustCount: Integer;
        More: Boolean;
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
        CustCount := Cust.COUNT;
        IF CustCount > 0 THEN BEGIN
            Cust.FIND('-');
            WHILE CustCount > 0 DO BEGIN
                CustCount := CustCount - 1;
                Cust.MARKEDONLY(FALSE);
                FirstCust := Cust."No.";
                LastCust := FirstCust;
                More := (CustCount > 0);
                WHILE More DO
                    IF Cust.NEXT = 0 THEN
                        More := FALSE
                    ELSE
                        IF NOT Cust.MARK THEN
                            More := FALSE
                        ELSE BEGIN
                            LastCust := Cust."No.";
                            CustCount := CustCount - 1;
                            IF CustCount = 0 THEN
                                More := FALSE;
                        END;
                IF SelectionFilter <> '' THEN
                    SelectionFilter := SelectionFilter + '|';
                IF FirstCust = LastCust THEN
                    SelectionFilter := SelectionFilter + FirstCust
                ELSE
                    SelectionFilter := SelectionFilter + FirstCust + '..' + LastCust;
                IF CustCount > 0 THEN BEGIN
                    Cust.MARKEDONLY(TRUE);
                    Cust.NEXT;
                END;
            END;
        END;
        EXIT(SelectionFilter);
    end;

    procedure SetSelection(var Cust: Record 18)
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
    end;
}

