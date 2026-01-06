
page 51523153 "Approved Store Requisitin Card"
{
    Caption = 'Approved Store Requisition Card';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Store Requisition";
    SourceTableView = WHERE(Status = CONST(Approved));

    layout
    {
        area(content)
        {
            group("")
            {
                field("No."; Rec."No.")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        Rec."Date Requisitioned" := TODAY;
                    end;
                }
                field("Date Requisitioned"; Rec."Date Requisitioned")
                {
                    Editable = false;
                }
                field("Date Required"; Rec."Date Required")
                {
                    Editable = false;
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                    Editable = false;
                }
                field("HOD ID"; Rec."HOD ID")
                {
                    Editable = false;
                }
                field(Department; Rec.Department)
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        DepartmentOnAfterValidate;
                    end;
                }
                field(Campus; Rec.Campus)
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        "Dimension Value".RESET;
                        "Dimension Value".SETRANGE("Dimension Value"."Dimension Code", 'Stations');
                        "Dimension Value".SETRANGE("Dimension Value".Code, Rec.Campus);
                        IF "Dimension Value".FIND('-') THEN Rec."Campus Name" := "Dimension Value".Name ELSE Rec."Campus Name" := '';
                    end;
                }
                field(Remarks; Rec.Remarks)
                {
                    Editable = false;
                }
                field("Entered By"; Rec."Entered By")
                {
                    Editable = false;
                }
                // field("User Name"; Rec."User Name")
                // {
                //     Editable = false;
                // }//todo
            }
            part("Apprvd Store Requisition Lines"; "Apprvd Store Requisition Lines")
            {
                SubPageLink = "No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Requisition Actions")
            {
                Caption = 'Requisition Actions';
                action("Post Store Requisition")
                {
                    Caption = 'Post Store Requisition';
                    Image = Post;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        IF Rec.Status = Rec.Status::Posted THEN
                            ERROR('The Document Has Already been Posted');

                        IF Rec.Status <> Rec.Status::Approved THEN
                            ERROR('The Document Has not yet been Approved');


                        //TESTFIELD("Issuing Store");
                        ReqLine.RESET;
                        ReqLine.SETRANGE(ReqLine."No.", Rec."No.");
                        // TESTFIELD("Issuing Store");

                        /* IF InventorySetup.GET THEN BEGIN
                            InventorySetup.TESTFIELD(InventorySetup."Item Jnl Template");
                            InventorySetup.TESTFIELD(InventorySetup."Item Jnl Batch");
                            GenJnline.RESET;
                            GenJnline.SETRANGE(GenJnline."Journal Template Name", InventorySetup."Item Jnl Template");
                            GenJnline.SETRANGE(GenJnline."Journal Batch Name", InventorySetup."Item Jnl Batch");
                            IF GenJnline.FIND('-') THEN GenJnline.DELETEALL;
                        END; *///todo

                        IF ReqLine.FIND('-') THEN BEGIN
                            REPEAT
                            BEGIN
                                ReqLine.TESTFIELD("Qty to Issue");
                                //Issue
                                LineNo := LineNo + 1000;
                                GenJnline.INIT;
                                //tod  GenJnline."Journal Template Name" := InventorySetup."Item Jnl Template";
                                //todo GenJnline."Journal Batch Name" := InventorySetup."Item Jnl Batch";
                                GenJnline."Line No." := LineNo;
                                GenJnline."Entry Type" := GenJnline."Entry Type"::"Negative Adjmt.";
                                GenJnline."Document No." := Rec."No.";
                                GenJnline."Item No." := ReqLine."Type No.";
                                GenJnline.VALIDATE("Item No.");
                                GenJnline."Location Code" := ReqLine."Location Code";
                                GenJnline.VALIDATE("Location Code");
                                GenJnline."Posting Date" := WORKDATE;
                                GenJnline.Description := ReqLine.Description;
                                GenJnline.Quantity := ReqLine."Qty to Issue";
                                GenJnline."Shortcut Dimension 1 Code" := Rec.Campus;
                                GenJnline.VALIDATE("Shortcut Dimension 1 Code");
                                // GenJnline."Shortcut Dimension 2 Code":=;
                                GenJnline.VALIDATE("Shortcut Dimension 2 Code");
                                //GenJnline.:=Department;
                                GenJnline.ValidateShortcutDimCode(3, Rec.Department);
                                //GenJnline.ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
                                GenJnline.VALIDATE(Quantity);
                                GenJnline.VALIDATE("Unit Amount");
                                /*GenJnline."Reason Code":='221';
                                GenJnline.VALIDATE("Reason Code");*/
                                GenJnline.INSERT(TRUE);

                                //ReqLine."Request Status":=ReqLine."Request Status"::Closed;
                            END;

                            UNTIL ReqLine.NEXT = 0;
                            //Post Entries
                            GenJnline.RESET;
                            //todo  GenJnline.SETRANGE(GenJnline."Journal Template Name", InventorySetup."Item Jnl Template");
                            //todo GenJnline.SETRANGE(GenJnline."Journal Batch Name", InventorySetup."Item Jnl Batch");
                            CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post", GenJnline);
                            //End Post entries

                            //Modify All
                            Post := FALSE;
                            Post := JournlPosted.PostedSuccessfully();
                            IF Post THEN;
                            //  ReqLine.MODIFYALL(ReqLine."Request Status",ReqLine."Request Status"::Closed);
                        END ELSE
                            ERROR('There are no Lines created for this Document');
                        Post := TRUE;
                        Rec.Status := Rec.Status::Posted;
                        Rec.MODIFY;
                        MESSAGE('Store Requisition Posted Successfully');
                        CurrPage.UPDATE;

                    end;
                }
                action(Cancel)
                {
                    Caption = 'Cancel';

                    trigger OnAction()
                    begin
                        IF NOT CONFIRM('Are you sure you want to Cancel this Approved Requisition?') THEN
                            EXIT;
                        Rec.Status := Rec.Status::Cancelled;
                        Rec.MODIFY;
                        MESSAGE('Store Requisition Cancelled Successfully');
                    end;
                }
                action("Print / Preview")
                {
                    Caption = 'Print / Preview';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        InternalRequisition.RESET;
                        InternalRequisition.SETRANGE(InternalRequisition."No.", Rec."No.");
                        REPORT.RUN(50192, TRUE, TRUE, InternalRequisition);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        OnAfterGetCurrRecord;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        //set the default values
        Rec."Entered By" := DATABASE.USERID;

        getUserName();
        Rec."Document Date" := TODAY;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Date Requisitioned" := TODAY;
        OnAfterGetCurrRecord;
    end;

    var
        "Dimension Value": Record "Dimension Value";
        User: Record "User Setup";
        "Department Name": Text[50];
        "User Name": Text[50];
        InternalRequisition: Record "Store Requisition";
        intRecLine: Record "Store Requisition Lines";
        email: Codeunit 397;
        userrec: Record "User Setup";
        hremp: Record "HR Employee";
        Employees: Record "HR Employee";
        mSubject: Text[250];
        mContent: Text[250];
        mEmails: Text[250];
        //todo  Mail: Codeunit "400";
        //todo  SMTPSetup: Record 409;
        Names: Text[250];
        "HR Employee": Record "HR Employee";
        Approvers: Record "HR Employee";
        Company: Record "Control InformationL";
        purchsetup: Record "Purchases & Payables Setup";
        UserMgt: Codeunit "User Setup Management BR";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        ReqLine: Record "Store Requisition Lines";
        InventorySetup: Record 313;
        GenJnline: Record 83;
        LineNo: Integer;
        Post: Boolean;
        JournlPosted: Codeunit "Journal Post Successful";
        ApprovalEntries: Page "Approval Entries";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition;
        HasLines: Boolean;
        AllKeyFieldsEntered: Boolean;
        FixedAsset: Record "Fixed Asset";
        Commitment: Codeunit "Budgetary Control";
        BCSetup: Record "Budgetary Control Setup";

    procedure getDepartmentName()
    begin
        /*//retrieve the department name from the database
            "Dimension Value".RESET;
            "Dimension Value".SETRANGE("Dimension Value"."Global Dimension No.",1);
            "Dimension Value".SETRANGE("Dimension Value".Code,Department);
            IF "Dimension Value".FIND('-') THEN "Department Name":="Dimension Value".Name ELSE "Department Name":='';
          */
        "Dimension Value".RESET;
        "Dimension Value".SETRANGE("Dimension Value"."Global Dimension No.", 1);
        "Dimension Value".SETRANGE("Dimension Value".Code, Rec.Department);
        IF "Dimension Value".FIND('-') THEN "Department Name" := "Dimension Value".Name ELSE "Department Name" := '';

    end;

    procedure getUserName()
    begin
        //retrieve the user name from the database
        User.RESET;
        IF User.GET(Rec."Entered By") THEN "User Name" := User."User ID" ELSE "User Name" := '';
    end;

    procedure SendForApproval()
    begin
        //check the status of the requisition in the database
        IF Rec.Status = Rec.Status::New THEN BEGIN
            InternalRequisition.RESET;
            InternalRequisition.SETRANGE(InternalRequisition."No.", Rec."No.");
            Rec.Status := Rec.Status::"Pending Approval";
            Rec."Prepared By" := DATABASE.USERID;
            Rec."Prepared Date" := WORKDATE;
            Rec."Prepared Time" := TIME;
            Rec.HODAction := 'Approved';
            purchsetup.RESET;
            purchsetup.FINDFIRST;
            //tod  Rec."Proc Mngr" := purchsetup."Tender Request No";
            Rec.MODIFY;
            MESSAGE('Requisition sent to HOD: ' + DATABASE.USERID);
            MESSAGE('The Internal Requisition has been SENT FOR APPROVAL');
        END
        ELSE BEGIN
            ERROR('Only New Internal Requisitions can be send for APPROVAL');
        END;
    end;

    procedure CheckLocations()
    begin
        intRecLine.SETRANGE(intRecLine."No.", Rec."No.");
        IF intRecLine.ISEMPTY THEN ERROR('Sorry, There are no Items to send');
        IF intRecLine.FIND('-') THEN
            REPEAT
                intRecLine.TESTFIELD("Type No.");
                intRecLine.TESTFIELD(Qty);
                intRecLine.TESTFIELD("Total Cost");
                intRecLine.TESTFIELD("Location Code");
                IF intRecLine."Total Units Due" > intRecLine."Item Balance" THEN
                    ERROR('The No. of items requested exceeds the availlable quantity!');
            UNTIL intRecLine.NEXT = 0;
    end;

    procedure InsertWorkflow()
    var
        subject: Text[30];
        lastNo: Integer;
    begin
        /*CurrJobs.GET;
        CurrJobs.FINDLAST;
        lastNo:=CurrJobs."No."+1;
        CurrJobs.INIT;
        subject:='Requisition ' + "No." + '.';
        CurrJobs."No.":=lastNo;
        CurrJobs.Key1:="No.";
        CurrJobs.VALIDATE(CurrJobs."No.");
        CurrJobs."Task-No.":='ALRTHOD';
        CurrJobs."Task-Description":='Alert HOD to take Action';
        CurrJobs."Station-No.":=Department;
        CurrJobs."From User ID":=USERID;
        CurrJobs."Date sent":=WorkDate;
        CurrJobs."Time sent":=TIME;
        CurrJobs."Workflow-No.":='P00004';
        CurrJobs."Workflow Detail-No.":=10000;
        CurrJobs.Type1:=CurrJobs.Type1::Template;
        CurrJobs."Document Type":=30;
        CurrJobs."Workflow-Type1":=CurrJobs."Workflow-Type1"::Plan;
        CurrJobs."Job-Type":=CurrJobs."Job-Type"::workflow;
        CurrJobs.Subject:=subject;
        CurrJobs.INSERT;*/

    end;

    procedure sendemailnotification()
    begin
        /*
        SMTPSetup.GET();
        hremp.RESET;
        hremp.SETRANGE(hremp."User ID","HOD ID");
        IF hremp.FIND('-') THEN BEGIN
        IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        
        IF Employees.FIND('-') THEN BEGIN
         //Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
         mSubject := 'Internal Requisition No '+"No.";
         mContent := 'Kindly approve the following internal Requsition No '+"No." ;
        
         mEmails := LOWERCASE(hremp."E-Mail");
        
         MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
        
        "HR Employee".RESET;
        "HR Employee".SETRANGE("HR Employee"."User ID",USERID);
        IF "HR Employee".FIND('-') THEN BEGIN
         MailProcessor.Sender("HR Employee"."E-Mail");
         MailProcessor.SenderName("HR Employee"."First Name"+"HR Employee"."Middle Name"+"HR Employee"."Last Name");
        END;
        
          MailProcessor.Subject(mSubject);
         MailProcessor.AddRecipient(mEmails);
         MailProcessor.Body(mContent);
         MailProcessor.Execute();
        END;
        END;
        */

    end;

    local procedure DepartmentOnAfterValidate()
    begin
        getDepartmentName
    end;

    local procedure OnAfterGetCurrRecord()
    begin
        xRec := Rec;
        //display the department name
        getDepartmentName();
        //get the user name
        getUserName();
    end;

    procedure LinesExists(): Boolean
    var
        PayLines: Record "Store Requistion Lines";
    begin
    end;
}

