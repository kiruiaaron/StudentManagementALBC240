table 51523251 "Procurement Request"
{
    DrillDownPageID = 51523436;
    LookupPageID = 51523436;

    fields
    {
        field(1;No;Code[60])
        {
            Editable = false;
        }
        field(2;Title;Text[250])
        {
        }
        field(3;"Requisition No";Code[20])
        {
            TableRelation = "Purchase Req Header";

            trigger OnValidate()
            begin
                
                
                   RequisitionLines.RESET;
                   RequisitionLines.SETRANGE(RequisitionLines."Requisition No","Requisition No");
                   IF RequisitionLines.FIND('-') THEN
                   BEGIN
                   REPEAT
                     RFQLines.INIT;
                     RFQLines."Requisition No":=No;
                     RFQLines."Line No":=RFQLines."Line No"+1000;
                     RFQLines.Type:=RequisitionLines.Type;
                     RFQLines.No:=RequisitionLines."Requisition No";
                     RFQLines.Description:=RequisitionLines.Description;
                     RFQLines.Quantity:=RequisitionLines.Qty;
                     RFQLines."Unit of Measure":=RequisitionLines."Unit of Measure";
                     /*RFQLines."Unit Price":=RequisitionLines."Unit Price";
                     RFQLines.Amount:=RequisitionLines."Total Cost";
                     RFQLines."Procurement Plan":=RequisitionLines."Procurement Plan";
                     RFQLines."Procurement Plan Item":=RequisitionLines."Procurement Plan Item";
                     RFQLines."Budget Line":=RequisitionLines."Budget Line";
                     RFQLines."Global Dimension 1 Code":=RequisitionLines."Global Dimension 1 Code";
                     RFQLines."Amount LCY":=RequisitionLines."Amount LCY";*/
                     IF NOT RFQLines.GET(RFQLines."Requisition No",RFQLines."Line No") THEN
                     RFQLines.INSERT;
                    // MESSAGE('INSERT');
                   UNTIL RequisitionLines.NEXT=0;
                   END;

            end;
        }
        field(4;"Procurement Plan No";Code[20])
        {
        }
        field(5;"Creation Date";Date)
        {
            Editable = false;
        }
        field(6;"User ID";Code[30])
        {
            Editable = false;
        }
        field(7;"Procurement Method";Code[20])
        {
        }
        field(8;"No.Series";Code[100])
        {
        }
        field(9;"Process Type";Option)
        {
            OptionCaption = ' ,Direct,RFQ,RFP,Tender,Low Value,Specially Permitted,EOI';
            OptionMembers = " ",Direct,RFQ,RFP,Tender,"Low Value","Specially Permitted",EOI;
        }
        field(10;"Procurement Plan Item";Code[20])
        {
        }
        field(11;"Supplier Category";Code[20])
        {
        }
        field(12;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
                
                /*
                PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");
                
                IF PurchaseReqDet.FIND('-') THEN  BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 2 Code":="Global Dimension 2 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;
                */

            end;
        }
        field(13;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 3 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));

            trigger OnValidate()
            begin
                /*
                PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");
                
                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 3 Code":="Global Dimension 3 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                
                 END;
                
                {
                IF "Global Dimension 2 Code" = '' THEN
                  EXIT;
                GetGLSetup;
                ValidateDimValue(GLSetup."Global Dimension 2 Code","Global Dimension 2 Code");
                
                }
                */

            end;
        }
        field(14;"Tender Opening Date";DateTime)
        {
        }
        field(15;"Tender Status";Option)
        {
            OptionCaption = ' ,New Tender,Retender,Approved,Cancelled,Postponed';
            OptionMembers = " ","New Tender",Retender,Approved,Cancelled,Postponed;
        }
        field(16;"Tender Closing Date";DateTime)
        {
        }
        field(18;Addedum;Text[30])
        {
        }
        field(19;SiteView;DateTime)
        {
        }
        field(20;Status;Option)
        {
            OptionCaption = 'New,Archived,Released';
            OptionMembers = New,Archived,"Pending Approval",Released;
        }
        field(21;"Return Date";Date)
        {
            Editable = true;
        }
    }

    keys
    {
        key(Key1;No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        IF No = '' THEN BEGIN

          //MESSAGE('No is empty');

        TESTFIELD("Process Type");

          IF "Process Type"="Process Type"::RFQ THEN
          BEGIN
          PurchSetup.GET;
        //todo  PurchSetup.TESTFIELD(PurchSetup."Request For Quotation Nos.");
        //todo  NoSeriesMgt.InitSeries(PurchSetup."Request For Quotation Nos.",xRec."No.Series",0D,No,"No.Series");
          //NoSeriesMgt.InitSeries(DefaultNoSeriesCode,OldNoSeriesCode,NewDate,NewNo,NewNoSeriesCode)

          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::RFP THEN
         // MESSAGE('%1',PurchSetup."Direct Prcmnt Nos");
          BEGIN
          PurchSetup.GET;
        //todo  PurchSetup.TESTFIELD(PurchSetup."Request For Quotation Nos.");
        //todo  NoSeriesMgt.InitSeries(PurchSetup."Request For Quotation Nos.",xRec."No.Series",0D,No,"No.Series");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::Tender THEN
          BEGIN
          PurchSetup.GET;
         //todo PurchSetup.TESTFIELD(PurchSetup."Tender Request No");
         //todo NoSeriesMgt.InitSeries(PurchSetup."Tender Request No",xRec."No.Series",0D,No,"No.Series");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::Direct THEN
          BEGIN
          PurchSetup.GET;
         //todo PurchSetup.TESTFIELD(PurchSetup."File Path");
         //todo NoSeriesMgt.InitSeries(PurchSetup."File Path",xRec."No.Series",0D,No,"No.Series");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;



        END;

        "User ID":=USERID;
        "Creation Date":=TODAY;
    end;

    trigger OnModify()
    begin
         //IF Closed=TRUE THEN
          //ERROR('The Tender details cannot be edited after it has been closed!');
    end;

    var
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        RFQLines: Record "51523252";
        CurrExchRate: Record "330";
        RequisitionHeader: Record "Purchase Req Header";
        RequisitionLines: Record "Purchase Req Line";
}

