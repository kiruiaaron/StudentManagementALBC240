

page 51523656 "Payroll Card"
{
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Payroll Header";

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                }
                field("Pay period"; Rec."Pay period")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(Narration; Rec.Narration)
                {
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("No of Employees"; Rec."No of Employees")
                {
                }
                field("Prev. No of Employees"; Rec."Prev. No of Employees")
                {
                }
                field("Total Amount"; Rec."Total Amount")
                {
                }
                field("Previous Total Amount"; Rec."Previous Total Amount")
                {
                }
                field("No of Approvals"; Rec."No of Approvals")
                {
                }
                field("Pending  Approvals"; Rec."Pending  Approvals")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
            }
            part(Lines; "Payroll Subform")
            {
                Caption = 'Lines';
                SubPageLink = "Payroll Period" = FIELD("Payroll Period"),
                              "Payroll Code" = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part(Attachments; "Attachment Factbox")
            {
                Caption = 'Attachments';
                SubPageLink = "Document No." = FIELD("No.");
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("File Attachment")
            {
                Caption = 'File Attachment';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page Attachments;
                RunPageLink = "Document No." = FIELD("No.");
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = Suite;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = Suite;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = Suite;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = Suite;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        // IF ApprovalsMgmt.CheckMainPayrollApprovalsWorkflowEnabled(Rec) THEN
                        //     ApprovalsMgmt.OnSendMainPayrollForApproval(Rec);//todo
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //todo    ApprovalsMgmt.OnCancelMainPayrollApprovalRequest(Rec);
                    end;
                }
            }
        }
        area(navigation)
        {
            action(Approvals)
            {
                Caption = 'Approvals';
                Image = Approvals;
                Promoted = true;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                begin
                    //todo  ApprovalEntries.Setfilters(DATABASE::"Payroll Header", 0, Rec."No.");
                    ApprovalEntries.RUN;
                end;
            }
            group("&Function")
            {
                Caption = '&Function';
                action("Generate Gross Amount")
                {
                    Caption = 'Generate Gross Amount';
                    Image = UpdateXML;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TESTFIELD(Status, Rec.Status::Open);
                        Rec.TESTFIELD(Type);

                        IF Rec."Payroll Period" = 0D THEN
                            ERROR('Insert the Payroll Period');

                        /*IF CheckEmpNo THEN ERROR('Please ensure all lines have Employee No.');
                        IF CheckDept THEN ERROR('Please ensure all lines have Deparment Code');
                        IF CheckCampus THEN ERROR('Please ensure all lines have Campus');
                        IF CheckAmnt THEN ERROR('Please ensure all lines have Amount');*/

                        /*IF PayrollPeriod.GET("Payroll Period")THEN
                          PayrollPeriod.TESTFIELD(Closed,FALSE);*/

                        IF UserSetup.GET(USERID) THEN
                            //todo IF NOT UserSetup."Payroll Access" THEN
                            ERROR('You are not allowed to use this function');

                        PayrollFullTime := FALSE;
                        PayrollPartTime := FALSE;

                        IF Rec.Type = Rec.Type::Fulltime THEN
                            PayrollFullTime := TRUE;

                        IF Rec.Type = Rec.Type::PartTime THEN
                            PayrollPartTime := TRUE;

                        IF CONFIRM('Generate Gross Amount for the Period ' + FORMAT(Rec."Payroll Period") + '?') = TRUE THEN BEGIN
                            LineNo := 0;
                            MonthlyVariance := 0;

                            PreviousMonth := CALCDATE('-1M', Rec."Payroll Period");

                            IF Rec.Type = Rec.Type::Fulltime THEN BEGIN
                                EmpLedgerEntry.RESET;
                                EmpLedgerEntry.SETRANGE("Payroll Period", PreviousMonth);
                                IF EmpLedgerEntry.FIND('-') THEN BEGIN
                                    REPEAT
                                        MonthlyVariance := 0;

                                        EmpPayroll.RESET;
                                        EmpPayroll.SETRANGE("No.", EmpLedgerEntry.Employee);
                                        EmpPayroll.SETFILTER("Posting Group", 'FULLTIME LECT|PAYROLL');
                                        IF EmpPayroll.FIND('-') THEN BEGIN
                                            LineNo := LineNo + 10000;
                                            PayrollLine.INIT;
                                            PayrollLine."Payroll Code" := Rec."No.";
                                            PayrollLine."Payroll Period" := Rec."Payroll Period";
                                            PayrollLine."Line No." := LineNo;
                                            PayrollLine.VALIDATE("Employee No.", EmpLedgerEntry.Employee);
                                            PayrollLine."Previous Payroll Period" := PreviousMonth;

                                            TotalAllowance := 0;
                                            Earn.RESET;
                                            Earn.SETRANGE(Earn."Earning Type", Earn."Earning Type"::"Normal Earning");
                                            Earn.SETRANGE(Earn."Non-Cash Benefit", FALSE);
                                            IF Earn.FIND('-') THEN BEGIN
                                                REPEAT
                                                    Assign.RESET;
                                                    Assign.SETRANGE(Assign."Payroll Period", PreviousMonth);
                                                    Assign.SETRANGE(Type, Assign.Type::Payment);
                                                    Assign.SETRANGE("Employee No", EmpLedgerEntry.Employee);
                                                    Assign.SETRANGE(Code, Earn.Code);
                                                    IF Assign.FIND('-') THEN
                                                        REPEAT
                                                            TotalAllowance := TotalAllowance + Assign.Amount;
                                                        UNTIL Assign.NEXT = 0;
                                                UNTIL Earn.NEXT = 0;
                                            END;



                                            //IF EmpLedgerEntry.Employee = '0362' THEN
                                            //MESSAGE('Basic Pay %1, Total Allowance %2', EmpLedgerEntry."Basic Pay",TotalAllowance);

                                            PayrollLine."Previous Gross Amount" := EmpLedgerEntry."Basic Pay" + TotalAllowance;
                                            PayrollLine.VALIDATE("Previous Gross Amount");
                                            //PayrollLine.Variance:=ABS(PayrollLine."Gross Amount"-PayrollLine."Previous Gross Amount");
                                            IF PayrollLine."Previous Gross Amount" <> 0 THEN
                                                PayrollLine.INSERT;
                                        END;

                                    UNTIL EmpLedgerEntry.NEXT = 0;
                                END;


                                PayrollLine2.RESET;
                                PayrollLine2.SETRANGE("Payroll Code", Rec."No.");
                                PayrollLine2.SETRANGE("Payroll Period", PreviousMonth);
                                IF PayrollLine2.FIND('-') THEN
                                    LineNo := PayrollLine2."Line No.";


                                EmpPayroll.RESET;
                                EmpPayroll.SETRANGE(Status, EmpPayroll.Status::Active);
                                EmpPayroll.SETFILTER("Posting Group", 'FULLTIME LECT|PAYROLL');
                                EmpPayroll.SETRANGE("Pay Period Filter", Rec."Payroll Period");
                                IF EmpPayroll.FIND('-') THEN BEGIN
                                    REPEAT
                                        MonthlyVariance := 0;

                                        EmpPayroll.CALCFIELDS("Total Allowances");
                                        LineNo := LineNo + 10000;

                                        PayrollLine2.RESET;
                                        PayrollLine2.SETRANGE("Payroll Code", Rec."No.");
                                        PayrollLine2.SETRANGE("Payroll Period", Rec."Payroll Period");
                                        PayrollLine2.SETRANGE("Employee No.", EmpPayroll."No.");
                                        IF PayrollLine2.FIND('-') THEN BEGIN

                                            PayrollLine2."Gross Amount" := EmpPayroll."Basic Pay" + EmpPayroll."Total Allowances";
                                            MonthlyVariance := ABS(PayrollLine2."Gross Amount" - PayrollLine2."Previous Gross Amount");
                                            PayrollLine2.Variance := MonthlyVariance;

                                            IF PayrollLine2."Gross Amount" <> 0 THEN
                                                PayrollLine2.MODIFY;

                                        END;

                                        PayrollLine2.RESET;
                                        PayrollLine2.SETRANGE("Payroll Code", Rec."No.");
                                        PayrollLine2.SETRANGE("Payroll Period", Rec."Payroll Period");
                                        PayrollLine2.SETRANGE("Employee No.", EmpPayroll."No.");
                                        IF NOT PayrollLine2.FIND('-') THEN BEGIN
                                            PayrollLine2.INIT;
                                            PayrollLine2."Payroll Code" := Rec."No.";
                                            PayrollLine2."Payroll Period" := Rec."Payroll Period";
                                            PayrollLine2."Line No." := LineNo;
                                            PayrollLine2.VALIDATE("Employee No.", EmpPayroll."No.");
                                            PayrollLine2."Gross Amount" := EmpPayroll."Basic Pay" + EmpPayroll."Total Allowances";
                                            PayrollLine2.Variance := ABS(PayrollLine2."Gross Amount" - PayrollLine2."Previous Gross Amount");
                                            IF NOT PayrollLine2.GET(Rec."Payroll Period", LineNo) THEN
                                                IF PayrollLine2."Gross Amount" <> 0 THEN
                                                    PayrollLine2.INSERT;

                                        END;

                                    UNTIL EmpPayroll.NEXT = 0;
                                END;
                            END;

                            //PartTime
                            IF Rec.Type = Rec.Type::PartTime THEN BEGIN
                                EmpLedgerEntry.RESET;
                                EmpLedgerEntry.SETRANGE("Payroll Period", PreviousMonth);
                                IF EmpLedgerEntry.FIND('-') THEN BEGIN
                                    REPEAT
                                        MonthlyVariance := 0;

                                        EmpPayroll.RESET;
                                        EmpPayroll.SETRANGE("No.", EmpLedgerEntry.Employee);
                                        EmpPayroll.SETRANGE("Posting Group", 'PARTTIME STAFF');
                                        IF EmpPayroll.FIND('-') THEN BEGIN
                                            LineNo := LineNo + 10000;
                                            PayrollLine.INIT;
                                            PayrollLine."Payroll Code" := Rec."No.";
                                            PayrollLine."Payroll Period" := Rec."Payroll Period";
                                            PayrollLine."Line No." := LineNo;
                                            PayrollLine.VALIDATE("Employee No.", EmpLedgerEntry.Employee);
                                            PayrollLine."Previous Payroll Period" := PreviousMonth;

                                            TotalAllowance := 0;
                                            Earn.RESET;
                                            Earn.SETRANGE(Earn."Earning Type", Earn."Earning Type"::"Normal Earning");
                                            Earn.SETRANGE(Earn."Non-Cash Benefit", FALSE);
                                            IF Earn.FIND('-') THEN BEGIN
                                                REPEAT
                                                    Assign.RESET;
                                                    Assign.SETRANGE(Assign."Payroll Period", PreviousMonth);
                                                    Assign.SETRANGE(Type, Assign.Type::Payment);
                                                    Assign.SETRANGE("Employee No", EmpLedgerEntry.Employee);
                                                    Assign.SETRANGE(Code, Earn.Code);
                                                    IF Assign.FIND('-') THEN
                                                        TotalAllowance := TotalAllowance + Assign.Amount;
                                                UNTIL Earn.NEXT = 0;
                                            END;


                                            PayrollLine."Previous Gross Amount" := TotalAllowance;//EmpLedgerEntry.TaxableAmount+
                                            PayrollLine.VALIDATE("Previous Gross Amount");
                                            //PayrollLine.Variance:=ABS(PayrollLine."Gross Amount"-PayrollLine."Previous Gross Amount");
                                            IF PayrollLine."Previous Gross Amount" <> 0 THEN
                                                PayrollLine.INSERT;
                                        END;

                                    UNTIL EmpLedgerEntry.NEXT = 0;
                                END;


                                PayrollLine2.RESET;
                                PayrollLine2.SETRANGE("Payroll Code", Rec."No.");
                                PayrollLine2.SETRANGE("Payroll Period", PreviousMonth);
                                IF PayrollLine2.FIND('-') THEN
                                    LineNo := PayrollLine2."Line No.";


                                EmpPayroll.RESET;
                                EmpPayroll.SETRANGE(Status, EmpPayroll.Status::Active);
                                EmpPayroll.SETRANGE("Posting Group", 'PARTTIME STAFF');
                                EmpPayroll.SETRANGE("Pay Period Filter", Rec."Payroll Period");
                                IF EmpPayroll.FIND('-') THEN BEGIN
                                    REPEAT
                                        MonthlyVariance := 0;

                                        EmpPayroll.CALCFIELDS("Total Allowances");
                                        LineNo := LineNo + 10000;

                                        PayrollLine2.RESET;
                                        PayrollLine2.SETRANGE("Payroll Code", Rec."No.");
                                        PayrollLine2.SETRANGE("Payroll Period", Rec."Payroll Period");
                                        PayrollLine2.SETRANGE("Employee No.", EmpPayroll."No.");
                                        IF PayrollLine2.FIND('-') THEN BEGIN

                                            PayrollLine2."Gross Amount" := EmpPayroll."Basic Pay" + EmpPayroll."Total Allowances";
                                            //PayrollLine2.Variance:=ABS(PayrollLine."Gross Amount"-PayrollLine."Previous Gross Amount");
                                            PayrollLine2.VALIDATE("Gross Amount");

                                            IF PayrollLine2."Gross Amount" <> 0 THEN
                                                PayrollLine2.MODIFY;

                                        END;

                                        PayrollLine2.RESET;
                                        PayrollLine2.SETRANGE("Payroll Code", Rec."No.");
                                        PayrollLine2.SETRANGE("Payroll Period", Rec."Payroll Period");
                                        PayrollLine2.SETRANGE("Employee No.", EmpPayroll."No.");
                                        IF NOT PayrollLine2.FIND('-') THEN BEGIN
                                            PayrollLine2.INIT;
                                            PayrollLine2."Payroll Code" := REC."No.";
                                            PayrollLine2."Payroll Period" := Rec."Payroll Period";
                                            PayrollLine2."Line No." := LineNo;
                                            PayrollLine2.VALIDATE("Employee No.", EmpPayroll."No.");

                                            PayrollLine2."Gross Amount" := EmpPayroll."Basic Pay" + EmpPayroll."Total Allowances";
                                            //PayrollLine2.Variance:=ABS(PayrollLine2."Gross Amount"-PayrollLine2."Previous Gross Amount");
                                            IF PayrollLine2."Employee No." = 'C0199' THEN
                                                MESSAGE('Previous Gross =%1 and Current Gross =%2', PayrollLine2."Previous Gross Amount", PayrollLine2."Gross Amount");

                                            PayrollLine2.VALIDATE("Gross Amount");
                                            //PayrollLine2.Variance:=MonthlyVariance;

                                            IF NOT PayrollLine2.GET(Rec."Payroll Period", LineNo) THEN
                                                IF PayrollLine2."Gross Amount" <> 0 THEN
                                                    PayrollLine2.INSERT;

                                        END;

                                    UNTIL EmpPayroll.NEXT = 0;
                                END;
                            END;

                            MESSAGE('Process Complete!');
                        END;

                    end;
                }
            }
        }
        area(reporting)
        {
            action("Payroll Summary")
            {
                Caption = 'Payroll Summary';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    IF Rec.Type = Rec.Type::Fulltime THEN BEGIN
                        EmpPayroll.RESET;
                        EmpPayroll.SETRANGE("Pay Period Filter", Rec."Payroll Period");
                        EmpPayroll.SETRANGE("Posting Group", 'FULLTIME LECT|PAYROLL');
                        PayrollSummary.SETTABLEVIEW(EmpPayroll);
                        PayrollSummary.RUN;
                    END;

                    IF Rec.Type = Rec.Type::PartTime THEN BEGIN
                        EmpPayroll.RESET;
                        EmpPayroll.SETRANGE("Pay Period Filter", Rec."Payroll Period");
                        EmpPayroll.SETRANGE("Posting Group", 'PARTTIME STAFF');
                        PayrollSummary.SETTABLEVIEW(EmpPayroll);
                        PayrollSummary.RUN;
                    END;
                end;
            }
            action("Payroll Report")
            {
                Caption = 'Payroll Reconciliation';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETRANGE("No.", Rec."No.");
                    LPayrollReport.SETTABLEVIEW(Rec);
                    LPayrollReport.RUN;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        IF Rec.Status <> Rec.Status::Open THEN
            CurrPage.EDITABLE(FALSE);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF Rec.Status = Rec.Status::Approved THEN
            ERROR('You are not allowed to make changes when the document is approved');
    end;

    trigger OnOpenPage()
    begin
        IF Rec.Status <> Rec.Status::Open THEN
            CurrPage.EDITABLE(FALSE);
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        LPayrollReport: Report "Payroll Reconciliation Report";
        PayrollSummary: Report "Payroll Summary";
        //todo ImprortPayroll: XMLport "51523023";
        AssignmentMatrix: Record "Assignment Matrix";
        PayrollLine: Record "Payroll Line";
        PayrollLine2: Record "Payroll Line";
        PayrollPeriod: Record "Payroll Period";
        TotalLineAmnt: Decimal;
        EmpPayroll: Record "Employee Payroll";
        EmpPayroll2: Record "Employee Payroll";
        LineNo: Integer;
        PreviousMonth: Date;
        EmpLedgerEntry: Record "CBSL Employee Ledger Entry";
        Earn: Record Earnings;
        Assign: Record "Assignment Matrix";
        TotalAllowance: Decimal;
        HREmp: Record "HR Employee";
        PayrollFullTime: Boolean;
        PayrollPartTime: Boolean;
        MonthlyVariance: Decimal;
        UserSetup: Record "User Setup";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;

    local procedure CheckDept(): Boolean
    var
        PayrollLine: Record "Payroll Line";
    begin
        /*PayrollLine.RESET;
        PayrollLine.SETRANGE("Payroll Period","Payroll Period");
        PayrollLine.SETRANGE("Department Code",'');
        EXIT(PayrollLine.FINDFIRST);*/

    end;

    local procedure CheckCampus(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        /*PayrollLine.RESET;
        PayrollLine.SETRANGE("Payroll Period","Payroll Period");
        PayrollLine.SETRANGE(Campus,'');
        EXIT(PayrollLine.FINDFIRST);*/

    end;

    local procedure CheckAmnt(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        PayrollLine.RESET;
        PayrollLine.SETRANGE("Payroll Period", Rec."Payroll Period");
        PayrollLine.SETRANGE("Gross Amount", 0);
        EXIT(PayrollLine.FINDFIRST);
    end;

    local procedure CheckEmpNo(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        PayrollLine.RESET;
        PayrollLine.SETRANGE("Payroll Period", Rec."Payroll Period");
        PayrollLine.SETRANGE("Employee No.", '');
        EXIT(PayrollLine.FINDFIRST);
    end;
}

