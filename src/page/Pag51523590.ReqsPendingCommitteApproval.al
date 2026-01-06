

page 51523590 "Reqs Pending Committe Approval"
{
    Caption = 'Requsitions Pending Committee Approval';
    CardPageID = "Requisition Committeee App Car";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Purchase Req Header";
    SourceTableView = WHERE(Status = FILTER(Approved),
                            "Requires Committee Approval" = FILTER(true),
                            "Commitee Approval Status" = FILTER("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Date Requisitioned"; Rec."Date Requisitioned")
                {
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Approval Status"; Rec."Approval Status")
                {
                }
                field("Estimated Cost"; Rec."Estimated Cost")
                {
                }
                field("Requires Committee Approval"; Rec."Requires Committee Approval")
                {
                }
                field("Commitee Approval Status"; Rec."Commitee Approval Status")
                {
                }
                field("Committee Approval Date"; Rec."Committee Approval Date")
                {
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
            action(Approve)
            {
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    UserSetup.GET(USERID);
                  //todo  UserSetup.TESTFIELD("PR Committee Approver", TRUE);
                    IF CONFIRM('Are you sure you want to send this document to committee approval?') THEN BEGIN
                       //todo Rec.TESTFIELD("Approval Status", "Approval Status"::Released);
                        Rec.TESTFIELD("Commitee Approval Status", Rec."Commitee Approval Status"::"Pending Approval");
                        Rec."Commitee Approval Status" := Rec."Commitee Approval Status"::Approved;
                        Rec."Committee Approval Date" := CURRENTDATETIME;
                        Rec.MODIFY;
                        MESSAGE('Successfully Approved');
                    END;
                end;
            }
            action(Reject)
            {
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    UserSetup.GET(USERID);
                   //todo UserSetup.TESTFIELD("PR Committee Approver", TRUE);

                    IF CONFIRM('Are you sure you want to reject this document?') THEN BEGIN
                      //todo  Rec.TESTFIELD("Approval Status", "Approval Status"::Released);
                        REC.TESTFIELD("Commitee Approval Status", Rec."Commitee Approval Status"::"Pending Approval");
                        Rec."Commitee Approval Status" := Rec."Commitee Approval Status"::Rejected;
                        Rec."Committee Approval Date" := CURRENTDATETIME;
                        Rec.MODIFY;
                        MESSAGE('Successfully Rejected');
                    END;
                end;
            }
        }
    }

    var
        UserSetup: Record "User Setup";
}

