page 51523582 "Card Register List"
{
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Card Register";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Account Number"; Rec."Account Number")
                {
                }
                field("Moodle ID"; Rec."Moodle ID")
                {
                }
                field("Account Name"; Rec."Account Name")
                {
                }
                field(Email; Rec.Email)
                {
                }
                field("National ID"; Rec."National ID")
                {
                }
                field(Phone; Rec.Phone)
                {
                }
                field("Account Sub code"; Rec."Account Sub code")
                {
                }
                field("Account sub Name"; Rec."Account sub Name")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                }
                field("Allow From"; Rec."Allow From")
                {
                }
                field("Allow To"; Rec."Allow To")
                {
                }
                field("Trans Date"; Rec."Trans Date")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field("Acc Join Year"; Rec."Acc Join Year")
                {
                }
                field(Picture; Rec.Picture)
                {
                }
                field("Account Status"; Rec."Account Status")
                {
                }
                field("Card Expiry Date"; Rec."Card Expiry Date")
                {
                }
                field("Account Category"; Rec."Account Category")
                {
                }
                field(Sync; Rec.Sync)
                {
                }
                field(SynU; Rec.SynU)
                {
                }
                field(SearchAcc; REC.SearchAcc)
                {
                }
                field(syncGateControl; Rec.syncGateControl)
                {
                }
                field("Allow Voter"; Rec."Allow Voter")
                {
                    Caption = 'Allow To Vote';
                }
                field(ElectionPeriod; Rec.ElectionPeriod)
                {
                    Caption = 'Election Period';
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Allow Student To Vote")
            {
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    isStudent: Boolean;
                begin

                    //MESSAGE("Account Number");
                    Rec.SETRANGE("Account Number", Rec."Account Number");
                    Rec.SETRANGE("Account Status", TRUE);
                    IF NOT (USERID IN ['KCAU\NAVSERVICE', 'KCAU\KENGATOBU', 'KCAU\MUKERE']) THEN
                        ERROR('Kindly note you are not allowed to run this report')
                    ELSE BEGIN
                        IF ((FORMAT(Rec."Account Category") = 'Student') AND Rec."Account Status" = TRUE) THEN BEGIN
                            Rec."Allow Voter" := TRUE;
                            Rec.MODIFY();
                            MESSAGE('Name: ' + Rec."Account Name" + ' allowed to vote.Kindly wait and proceed to evoting.kcau.ac.ke');
                        END ELSE BEGIN
                            REC."Allow Voter" := FALSE;
                            Rec.MODIFY();
                            MESSAGE('Name: ' + Rec."Account Name" + ' not allowed to vote.Kindly contact administrator.');
                        END;
                        Rec.RESET;
                    END;
                end;
            }
            action("Sync Access Control Data")
            {

                trigger OnAction()
                begin
                    //MESSAGE("Account Number");
                    Rec.SETRANGE("Account Number", Rec."Account Number");
                    IF NOT (USERID IN ['KCAU\NAVSERVICE', 'KCAU\KENGATOBU']) THEN
                        ERROR('Kindly note you are not allowed to run this report')
                    ELSE BEGIN

                        Rec.syncGateControl := TRUE;
                        REC.Sync := TRUE;
                        Rec.SynU := FALSE;
                        Rec.SearchAcc := FALSE;
                        Rec.MODIFY();
                        MESSAGE('Name: ' + Rec."Account Name" + ' Record has been reset sucessfully.');

                        Rec.RESET;
                    END;
                end;
            }
            action("Allow Virtual Campus")
            {

                trigger OnAction()
                begin
                    //MESSAGE("Account Number");
                    Rec.SETRANGE("Account Number", Rec."Account Number");
                    IF NOT (USERID IN ['KCAU\NAVSERVICE', 'KCAU\KENGATOBU']) THEN
                        ERROR('Kindly note you are not allowed to run this report')
                    ELSE BEGIN

                        Rec.syncGateControl := FALSE;
                        Rec.Sync := TRUE;
                        Rec.SynU := TRUE;
                        Rec.SearchAcc := FALSE;
                        Rec."Account Status" := TRUE;
                        Rec."Allow Voter" := FALSE;
                        Rec.MODIFY();
                        MESSAGE('Name: ' + Rec."Account Name" + ' Record has been reset sucessfully.');

                        REC.RESET;
                    END;
                end;
            }
            action("Create Account")
            {

                trigger OnAction()
                begin
                    //MESSAGE("Account Number");
                    rEC.SETRANGE("Account Number", Rec."Account Number");
                    IF NOT (USERID IN ['KCAU\NAVSERVICE', 'KCAU\KENGATOBU']) THEN
                        ERROR('Kindly note you are not allowed to run this report')
                    ELSE BEGIN

                        Rec.syncGateControl := FALSE;
                        REC.Sync := TRUE;
                        rec.SynU := FALSE;
                        Rec.SearchAcc := FALSE;
                        Rec."Account Status" := TRUE;
                        REC."Allow Voter" := FALSE;
                        rec.MODIFY();
                        MESSAGE('Name: ' + Rec."Account Name" + ' Record has been reset sucessfully.');

                        Rec.RESET;
                    END;
                end;
            }
            action("Search Account")
            {

                trigger OnAction()
                begin
                    //MESSAGE("Account Number");
                    Rec.SETRANGE("Account Number", Rec."Account Number");
                    IF NOT (USERID IN ['KCAU\NAVSERVICE', 'KCAU\KENGATOBU']) THEN
                        ERROR('Kindly note you are not allowed to run this report')
                    ELSE BEGIN

                        Rec.syncGateControl := FALSE;
                        Rec.Sync := TRUE;
                        Rec.SynU := FALSE;
                        REC.SearchAcc := TRUE;
                        Rec."Account Status" := TRUE;
                        Rec."Allow Voter" := FALSE;
                        Rec.MODIFY();
                        MESSAGE('Name: ' + Rec."Account Name" + ' Record has been reset sucessfully.');

                        Rec.RESET;
                    END;
                end;
            }
            action("Deny Virtual Campus")
            {

                trigger OnAction()
                begin
                    //MESSAGE("Account Number");
                    Rec.SETRANGE("Account Number", Rec."Account Number");
                    IF NOT (USERID IN ['KCAU\NAVSERVICE', 'KCAU\KENGATOBU']) THEN
                        ERROR('Kindly note you are not allowed to run this report')
                    ELSE BEGIN

                        REC.syncGateControl := FALSE;
                        Rec.Sync := TRUE;
                        Rec.SynU := TRUE;
                        Rec.SearchAcc := FALSE;
                        REC."Account Status" := FALSE;
                        Rec."Allow Voter" := FALSE;
                        Rec.MODIFY();
                        MESSAGE('Name: ' + Rec."Account Name" + ' Record has been reset sucessfully.');

                        Rec.RESET;
                    END;
                end;
            }
        }
    }
}

