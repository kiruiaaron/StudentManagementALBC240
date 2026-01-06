

page 51523532 "User Setup FP"
{
    Caption = 'User Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = 91;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies a user ID.';
                }
                field("Allow Posting From"; Rec."Allow Posting From")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the earliest date on which the user is allowed to post to the company.';
                }
                field("Allow Posting To"; Rec."Allow Posting To")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the last date on which the user is allowed to post to the company.';
                }
                // field("Employee ID"; Rec."Employee ID")
                // {
                //     Editable = false;
                // }//todo
                field("E-Mail"; Rec."E-Mail")
                {
                    Editable = false;
                }
                // field("Imprest Account"; Rec."Imprest Account")
                // {
                // }//todo
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Imprest A/C")
            {
                action("Create Imprest A/C")
                {
                    Image = CustomerGroup;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF GUSerRec.GET(USERID) THEN
                            //todoIF NOT GUSerRec."Finance Controller" THEN
                                ERROR('You are not allowed to use this function');

                        //todoIF Rec."Imprest Account" <> '' THEN
                        //todo ERROR('Imprest Account No %1 already exists', Rec."Imprest Account");

                        /* IF Rec.Cust.GET(FORMAT('IMP-' + Rec."Employee ID")) THEN
                            ERROR('Employee No %1 already exists in the Cust table', "Employee ID")
                        ELSE BEGIN
                            IF Emp.GET("Employee ID") THEN
                                EmpName := COPYSTR(Emp."First Name" + ' ' + Emp."Middle Name" + ' ' + Emp."Last Name", 1, 50);
                            Cust.INIT;
                            Cust."No." := 'IMP-' + "Employee ID";
                            Cust."Customer Type" := Cust."Customer Type"::Customer;
                            Cust.Name := EmpName;
                            Cust."Customer Posting Group" := 'IMPREST';
                            Cust."Gen. Bus. Posting Group" := 'LOCAL';
                            Cust."VAT Bus. Posting Group" := 'NATIONAL';
                            Cust."E-Mail" := "E-Mail";
                            IF NOT Cust.GET('IMP-' + "Employee ID") THEN BEGIN
                                Cust.INSERT;
                                MESSAGE('Employee No %1 has been created successfully added to the Cust table', "Employee ID");
                                "Imprest Account" := Cust."No.";
                                Rec.MODIFY;

                                /*IF CONFIRM('Open the Imprest Account Card')=TRUE THEN BEGIN
                                  Cust.RESET;
                                  Cust.SETRANGE("No.",('IMP-'+"Employee ID"));
                                  IF Cust.FINDFIRST THEN
                                    PAGE.RUNMODAL(21,Cust);
                                END;
                            END;
                        END; *///todo

                    end;
                }
                action("Customer Card")
                {
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 21;
                    //todo  RunPageLink = "No." = FIELD("Imprest Account");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // GNAVAdmin:=FALSE;
        // IF (GUSerRec.GET(USERID) AND (GUSerRec."NAV Admin")) THEN BEGIN
        //  GNAVAdmin:=TRUE;
        //  CurrPage.EDITABLE(TRUE);
        // END ELSE BEGIN
        //  GNAVAdmin:=FALSE;
        //  CurrPage.EDITABLE(FALSE);
        // END;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        // IF NOT GNAVAdmin THEN
        //  ERROR('You are not allowed to Delete this record');
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        // IF NOT GNAVAdmin THEN
        //  ERROR('You are not allowed to Insert this record');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // IF NOT GNAVAdmin THEN
        //   ERROR('You are not allowed to Modify this record');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // IF NOT GNAVAdmin THEN
        // ERROR('You are not allowed to Insert this record');
    end;

    trigger OnOpenPage()
    begin
        Rec.HideExternalUsers;
        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\KISATO', 'KCAU\EODUOL', 'KCAU\FKIOKO']) THEN
            ERROR('You are not allowed to open this page');
    end;

    var
        GUSerRec: Record "User Setup";
        GNAVAdmin: Boolean;
        Cust: Record Customer;
        Emp: Record "HR Employee";
        EmpName: Text;
}

