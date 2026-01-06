
page 51523265 "KUCCPS Data Lines"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "KUCCPS Data Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Create Application"; Rec."Create Application")
                {
                }
                field("KCSE Index No."; Rec."KCSE Index No.")
                {
                }
                field("Other Name"; Rec."Other Name")
                {
                    Caption = 'Name';
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Postal Address"; Rec."Postal Address")
                {
                }
                field("Postal Code"; Rec."Postal Code")
                {
                }
                field("Postal Town"; Rec."Postal Town")
                {
                }
                field("Mobile No."; Rec."Mobile No.")
                {
                }
                field("Second Mobile No."; Rec."Second Mobile No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Primary Email"; Rec."Primary Email")
                {
                }
                field("Secondary Email"; Rec."Secondary Email")
                {
                }
                field(Institution; Rec.Institution)
                {
                }
                field("Programme Code"; Rec."Programme Code")
                {
                }
                field("Programme Name"; Rec."Programme Name")
                {
                }
                field("KCA Programme Code"; Rec."KCA Programme Code")
                {
                }
                field("Report Status"; Rec."Report Status")
                {
                }
                field("Intake Code"; Rec."Intake Code")
                {
                }
                field("Continuing Student"; Rec."Continuing Student")
                {

                    trigger OnValidate()
                    begin
                        IF NOT Rec."Continuing Student"
                          THEN
                            Rec."Continuing Student No." := '';

                        CurrPage.UPDATE;
                    end;
                }
                field("Continuing Student No."; Rec."Continuing Student No.")
                {
                    Editable = StudentEnabled;
                }
                field("Application No"; Rec."Application No")
                {
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Import KUCCPS Data")
                {
                    Caption = 'Import KUCCPS Data';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        //TODO  ImportKUCCPSData.RUN;
                        CLEARALL;
                    end;
                }
                action(Application)
                {
                    Caption = 'Application';
                    Image = "Order";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Application Form Header";
                    RunPageLink = "Application No." = FIELD("Application No");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IF Rec."Continuing Student" THEN
            StudentEnabled := TRUE
        ELSE
            StudentEnabled := FALSE;
    end;

    trigger OnInit()
    begin
        StudentEnabled := FALSE;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF Rec."Continuing Student" THEN
            StudentEnabled := TRUE
        ELSE
            StudentEnabled := FALSE;
    end;

    trigger OnOpenPage()
    begin

        IF Rec."Continuing Student" THEN
            StudentEnabled := TRUE
        ELSE
            StudentEnabled := FALSE;
    end;

    var
        //TODO  ImportKUCCPSData: XMLport "51523014";
        StudentEnabled: Boolean;
}

