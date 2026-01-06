
page 51523052 "HELB Data Lines"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "HELB Data Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    Editable = false;
                }
                field("Line No"; Rec."Line No")
                {
                    Editable = false;
                }
                field("ID No"; Rec."ID No")
                {
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Account No"; Rec."Account No")
                {
                }
                field("Student Name"; Rec."Student Name")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                    Caption = 'Department Code';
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
                action("Import HELB Data")
                {
                    Caption = 'Import HELB Data';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //TODO ImportHELBData.RUN;
                        CLEARALL;
                    end;
                }
            }
        }
    }

    // var
    //     ImportHELBData: XMLport "51523013";//TODO
}

