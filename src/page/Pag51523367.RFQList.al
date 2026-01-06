

page 51523367 "RFQ List"
{
    CardPageID = "RFQ Card";
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "RFQ Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Your Reference"; Rec."Your Reference")
                {
                }
                field("Posting Description"; Rec."Posting Description")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        FilterDataRec.ADDRECORD('RFQ TABLE', RFQheader);
        FilterDataRec.ADDFIELD('RFQ TABLE', RFQheader.Status, '= New');
        FilterDataRec.PAGECAPTION := 'RFQ Filter';
        //FilterDataRec.RUNMODAL;
        Rec.SETVIEW(FilterDataRec.GETVIEW('RFQ TABLE'));
    end;

    trigger OnOpenPage()
    begin
        FilterDataRec.ADDRECORD('RFQ TABLE', RFQheader);
        FilterDataRec.ADDFIELD('RFQ TABLE', RFQheader.Status, '= New');
        FilterDataRec.PAGECAPTION := 'RFQ Filter';
        //FilterDataRec.RUNMODAL;
        Rec.SETVIEW(FilterDataRec.GETVIEW('RFQ TABLE'));
    end;

    var
        RFQheader: Record "RFQ Header";
        FilterDataRec: FilterPageBuilder;
}

