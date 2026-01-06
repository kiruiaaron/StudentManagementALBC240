
page 51523057 "Dropped Student"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = Customer;
    /* SourceTableView = WHERE("Customer Type" = CONST(Student),
                            Status = FILTER(<> Registration | Current));//TODO
 */
    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Caption = 'No.(*)';
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                // field("ID No"; Rec."ID No")
                // {
                //     Editable = false;
                // }//TODO
                field("Date Registered"; Rec."Date Registered")
                {
                    Editable = false;
                }
                field(Citizenship; Rec.Citizenship)
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Editable = false;
                }
                // field(Gender; Rec.Gender)
                // {
                //     Editable = true;
                // }//TODO
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                    Editable = false;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    Editable = false;
                }
                field(Religion; Rec.Religion)
                {
                    Editable = false;
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                    Caption = 'Posting Group';
                    Editable = false;
                }
                field(Blocked; Rec.Blocked)
                {
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    Editable = false;

                    trigger OnDrillDown()
                    var
                        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
                        CustLedgEntry: Record "Cust. Ledger Entry";
                    begin
                        DtldCustLedgEntry.SETRANGE("Customer No.", Rec."No.");
                        Rec.COPYFILTER("Global Dimension 1 Filter", DtldCustLedgEntry."Initial Entry Global Dim. 1");
                        Rec.COPYFILTER("Global Dimension 2 Filter", DtldCustLedgEntry."Initial Entry Global Dim. 2");
                        Rec.COPYFILTER("Currency Filter", DtldCustLedgEntry."Currency Code");
                        CustLedgEntry.DrillDownOnEntries(DtldCustLedgEntry);
                    end;
                }
            }
            group("Next Of Kin")
            {
                Caption = 'Next Of Kin';
                part("Student Kin1"; "Student Kin1")
                {
                    SubPageLink = "Student No" = FIELD("No.");
                }
            }
            group("Education History")
            {
                Caption = 'Education History';
                part("Student Education History"; "Student Education History")
                {
                    SubPageLink = "Student No." = FIELD("No.");
                }
            }
            group(Comments)
            {
                Caption = 'Comments';
            }
            group("Contact Details")
            {
                Caption = 'Contact Details';
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                field("Post Code"; Rec."Post Code")
                {
                }
                field(City; Rec.City)
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                field("Telex No."; Rec."Telex No.")
                {
                }
                field("Fax No."; Rec."Fax No.")
                {
                }
            }
            group(Sponsor)
            {
                Caption = 'Sponsor';
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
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
                action("Re-Activate Record")
                {
                    Caption = 'Re-Activate Record';

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to re-activate student?', TRUE) = TRUE THEN BEGIN
                            //TODO  Rec.Status := Rec.Status::Current;
                            Rec.MODIFY;
                        END;
                    end;
                }
                action("Print Termination Details")
                {
                    Caption = 'Print Termination Details';
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        StudRec.RESET;
                        StudRec.SETFILTER(StudRec."No.", Rec."No.");
                        IF StudRec.FIND('-') THEN BEGIN
                            REPORT.RUN(39106730, TRUE, TRUE, StudRec)
                        END;
                    end;
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Customer Type" := Rec."Customer Type"::Student;
    end;

    var
        PictureExists: Boolean;
        StudRec: Record Customer;
}

