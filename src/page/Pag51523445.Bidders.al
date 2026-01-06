

page 51523445 Bidders
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Bidders;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tender Doc Receipt Date"; Rec."Tender Doc Receipt Date")
                {
                    Caption = 'Receipt Date';
                }
                field("Receipt No."; Rec."Receipt No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Tender Amount"; Rec."Tender Amount")
                {
                    Caption = ' Amount';
                }
                field("Bid Security Amount"; Rec."Bid Security Amount")
                {
                }
                field("No. of Copies Submitted"; Rec."No. of Copies Submitted")
                {
                }
                field("Technical Marks Awarded"; Rec."Technical Marks Awarded")
                {
                    Editable = false;
                }
                field("Financial Marks Awarded"; Rec."Financial Marks Awarded")
                {
                }
                field(Successful; Rec.Successful)
                {

                    trigger OnValidate()
                    begin
                        /*IF Successful THEN BEGIN
                        
                          IF CONFIRM('Are u sure u want to award the tender to this Supplier',TRUE) THEN BEGIN
                            TenderHead.RESET;
                            TenderHead.SETRANGE(No,"Ref No.");
                            TenderHead.SETRANGE(Status,TenderHead.Status::Archived);
                            IF TenderHead.FIND('-') THEN BEGIN
                              IF PurchReq.GET(TenderHead."Requisition No") THEN
                              IF USERID = PurchReq."Assigned User ID" THEN BEGIN
                               PurchReq."Supplier Code":=Supplier;
                               PurchReq.MODIFY;
                              END ELSE ERROR( 'User %1 has not been assigned permission to generate Purchase Order for this requisition',USERID);
                            END;
                          END ELSE EXIT;
                        END;// ELSE ERROR('No Supplier has won this tender');
                        */

                    end;
                }
                field(Supplier; Rec.Supplier)
                {
                }
                field("Physical Address"; Rec."Physical Address")
                {
                }
                field("Postal Address"; Rec."Postal Address")
                {
                }
                field(City; Rec.City)
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Telephone No"; Rec."Telephone No")
                {
                }
                field("Mobile No"; Rec."Mobile No")
                {
                }
                field("Contact Person"; Rec."Contact Person")
                {
                }
                field("Pre Qualified"; Rec."Pre Qualified")
                {
                }
                field("Proceed to Tech Evaluation"; Rec."Proceed to Tech Evaluation")
                {
                }
                field("Fixed Asset No"; Rec."Fixed Asset No")
                {
                }
                field("Cheque No"; Rec."Cheque No")
                {
                }
                field(Response; Rec.Response)
                {
                }
            }
        }
    }

    actions
    {
    }
}

