

page 51523648 "Notification Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Notification;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Subject; Rec.Subject)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(Network; Rec.Network)
                {
                }
                field("Message Type"; Rec."Message Type")
                {
                }
                field(Activate; Activate)
                {
                }
                field("Send Manual"; Rec."Send Manual")
                {
                }
                field("USSD Users Only"; Rec."USSD Users Only")
                {
                }
                field("Transactions Notification"; Rec."Transactions Notification")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field(Duration; Rec.Duration)
                {
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                }
                field(Frequency; Rec.Frequency)
                {
                }
                field("Next Run Date"; Rec."Next Run Date")
                {
                    Editable = false;
                }
                field("Last Run Date"; Rec."Last Run Date")
                {
                }
            }
            part("Notification Lines"; "Notification Lines")
            {
                SubPageLink = No = FIELD(Code);
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Mail Templates")
            {
                Caption = '&Mail Templates';
                Image = Template;
                group("Approval Mail Template")
                {
                    Caption = 'Approval Mail Template';
                    Image = Template;
                    action(Import)
                    {
                        Caption = 'Import';
                        Ellipsis = true;
                        Image = Import;

                        trigger OnAction()
                        var
                            RBAutoMgt: Codeunit 419;
                        //todo BLOBRef: Record 99008535;
                        begin
                            Rec.CALCFIELDS(Template);
                            IF Rec.Template.HASVALUE THEN
                                AppTemplateExists := TRUE;

                            /*  IF RBAutoMgt.BLOBImport(BLOBRef, '*.HTM') = '' THEN
                                 EXIT;

                             Rec.Template := BLOBRef.Blob;//todo
  */
                            IF AppTemplateExists THEN
                                IF NOT CONFIRM(Text002, FALSE, Rec.FIELDCAPTION(Template)) THEN
                                    EXIT;
                            CurrPage.SAVERECORD;
                        end;
                    }
                    action("E&xport")
                    {
                        Caption = 'E&xport';
                        Ellipsis = true;
                        Image = Export;
                        Promoted = false;

                        trigger OnAction()
                        var
                            RBAutoMgt: Codeunit 419;
                        //todo  BLOBRef: Record 99008535;
                        begin
                            Rec.CALCFIELDS(Template);
                            IF Rec.Template.HASVALUE THEN BEGIN
                                //todo  BLOBRef.Blob := Rec.Template;
                                //todo RBAutoMgt.BLOBExport(BLOBRef, '*.HTM', TRUE);
                            END;
                        end;
                    }
                    action(Delete)
                    {
                        Caption = 'Delete';
                        Ellipsis = true;
                        Image = Delete;

                        trigger OnAction()
                        begin
                            Rec.CALCFIELDS(Template);
                            IF Rec.Template.HASVALUE THEN
                                IF CONFIRM(Text003, FALSE, Rec.FIELDCAPTION(Template)) THEN BEGIN
                                    CLEAR(Rec.Template);
                                    CurrPage.SAVERECORD;
                                END;
                        end;
                    }
                    // separator()
                    // {
                    // }
                }
            }
        }
        area(processing)
        {
            action(Send)
            {
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*SMSSetup.GET;
                    IF ((Type= Type::SMS) AND (Activate)) THEN BEGIN
                    IF (("Message Type" = "Message Type"::Holiday) AND ("Send Manual")) THEN BEGIN
                    UssdUser.RESET;
                    UssdUser.SETRANGE(UssdUser.RegistrationStatus,1);
                    UssdUser.SETRANGE(UssdUser."Account Lock Status",TRUE);
                    IF UssdUser.FIND('-') THEN BEGIN
                    REPEAT
                    SMSLines.RESET;
                    SMSLines.SETRANGE(SMSLines.No,Code);
                    IF SMSLines.FIND('-') THEN BEGIN
                    SMSs:=STRSUBSTNO(SMSLines.Text);
                    SMSUrl:=STRSUBSTNO('http://196.202.240.163/smspost/sms.aspx?thirdpartyid=%1&clientid=%2&username=%3&password=%4&shortcode=%5&number=%6&text=%7',
                    UssdUser.CIF+FORMAT(TODAY)+'2',SMSSetup."Client ID",SMSSetup.Username,SMSSetup.Password,SMSSetup."Short Code",UssdUser.MobileNumber,SMSs);
                    HYPERLINK(SMSUrl);
                    END;
                    UNTIL UssdUser.NEXT=0;
                    END;
                    END ELSE IF (("Message Type" = "Message Type"::Notice) AND ("Send Manual") AND ("USSD Users Only")) THEN BEGIN
                    IF Network = Network::ETL THEN BEGIN
                    UssdUser.RESET;
                    UssdUser.SETRANGE(UssdUser.Wallet,UssdUser.Wallet::"ECO-Cash");
                    IF UssdUser.FIND('-') THEN BEGIN
                    REPEAT
                    
                    SMSLines.RESET;
                    SMSLines.SETRANGE(SMSLines.No,Code);
                    IF SMSLines.FIND('-') THEN BEGIN
                    SMSs:=STRSUBSTNO(SMSLines.Text);
                    SMSUrl:=STRSUBSTNO('http://196.202.240.163/smspost/sms.aspx?thirdpartyid=%1&clientid=%2&username=%3&password=%4&shortcode=%5&number=%6&text=%7',
                    UssdUser.CIF+FORMAT(TODAY),SMSSetup."Client ID",SMSSetup.Username,SMSSetup.Password,SMSSetup."Short Code",UssdUser.MobileNumber,SMSs);
                    HYPERLINK(SMSUrl);
                    END;
                    UNTIL UssdUser.NEXT=0;
                    END;
                    END;
                    END;
                    END;
                    */

                end;
            }
        }
    }

    var
        AppTemplateExists: Boolean;
        Text002: Label 'Do you want to replace the existing template %1 %2?';
        Text003: Label 'Do you want to delete the template %1?';
        Text004: Label 'Do you want to run the overdue check by the %1?';
        Cust: Record Customer;
        Vend: Record 23;
        SMSSetup: Record "SMS Setup";
        SMSUrl: Text;
        SMS: Record Notification;
        SMSLines: Record  "Notification Line";
        SMSs: Text;
}

