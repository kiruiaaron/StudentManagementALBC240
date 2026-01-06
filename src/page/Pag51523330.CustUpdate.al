

page 51523330 "Cust Update"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Cust Update";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Student No"; Rec."Student No")
                {
                }
                field("ID Number"; Rec."ID Number")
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
                action("Import HELB Data")
                {
                    Caption = 'Import HELB Data';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                      //todo  ImportStudData.RUN;
                        CLEARALL;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IF GStudentRec.GET(Rec."Student No") THEN BEGIN
            //IF GStudentRec."ID No" = '' THEN
          //todo  GStudentRec."ID No" := Rec."ID Number";
            GStudentRec.MODIFY(TRUE);
        END;
    end;

    var
       //todo ImportStudData: XMLport "51523015";
        GStudentRec: Record Customer;
}

