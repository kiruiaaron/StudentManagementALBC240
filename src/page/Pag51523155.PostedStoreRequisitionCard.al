

page 51523155 "Posted Store Requisition Card"
{
    Caption = 'Approved Store Requisition Card';
    DeleteAllowed = false;
    Editable = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Store Requisition";
    SourceTableView = WHERE(Status = CONST(Posted));

    layout
    {
        area(content)
        {
            group("")
            {
                field("No."; Rec."No.")
                {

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
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                }
                field("HOD ID"; Rec."HOD ID")
                {
                }
                field(Department; Rec.Department)
                {

                    trigger OnValidate()
                    begin
                        DepartmentOnAfterValidate;
                    end;
                }
                field(Campus; Rec.Campus)
                {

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
                }
                field("Entered By"; Rec."Entered By")
                {
                    Editable = false;
                }
                // field("User Name"; Rec."User Name")
                // {
                //     Editable = false;
                // }
            }
            part("Store Requisition Lines"; "Store Requisition Lines")
            {
                SubPageLink = "No." = FIELD("No.");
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
        //todo Mail: Codeunit "400";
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
            Rec."Prepared Date" := TODAY;
            Rec."Prepared Time" := TIME;
            Rec.HODAction := 'Approved';
            purchsetup.RESET;
            purchsetup.FINDFIRST;
            //todo   Rec."Proc Mngr" := purchsetup."Tender Request No";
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
        CurrJobs."Date sent":=TODAY;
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
        /*HasLines:=FALSE;
        PayLines.RESET;
        PayLines.SETRANGE(PayLines."Requistion No", Rec."No.");
         IF PayLines.FIND('-') THEN BEGIN
            HasLines:=TRUE;
            EXIT(HasLines);
         END;
       */

    end;
}

