table 51523424 "BioStar-Customer"
{
    Caption = 'Customer';
    DataCaptionFields = "No.",Name;
    DrillDownPageID = 22;
    LookupPageID = 22;
    Permissions = TableData 21=r,
                  TableData 167=r,
                  TableData 249=rd,
                  TableData 5900=r,
                  TableData 5940=rm,
                  TableData 5965=rm,
                  TableData 7002=rd,
                  TableData 7004=rd;

    fields
    {
        field(1;"No.";Code[20])
        {
            Caption = 'No.';
        }
        field(2;Name;Text[100])
        {
            Caption = 'Name';
        }
        field(3;"Search Name";Code[50])
        {
            Caption = 'Search Name';
        }
        field(4;"Name 2";Text[50])
        {
            Caption = 'Name 2';
        }
        field(5;Address;Text[50])
        {
            Caption = 'Address';
        }
        field(6;"Address 2";Text[50])
        {
            Caption = 'Address 2';
        }
        field(7;City;Text[30])
        {
            Caption = 'City';
            TableRelation = IF ("Country/Region Code"=CONST()) "Post Code".City
                            ELSE IF ("Country/Region Code"=FILTER(<>'')) "Post Code".City WHERE ("Country/Region Code"=FIELD("Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(8;Contact;Text[50])
        {
            Caption = 'Contact';

            trigger OnLookup()
            var
                ContactBusinessRelation: Record "5054";
                Cont: Record Contact;
            begin
            end;
        }
        field(9;"Phone No.";Text[100])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(10;"Telex No.";Text[20])
        {
            Caption = 'Telex No.';
        }
        field(11;"Document Sending Profile";Code[20])
        {
            Caption = 'Document Sending Profile';
            TableRelation = "Document Sending Profile".Code;
        }
        field(14;"Our Account No.";Text[20])
        {
            Caption = 'Our Account No.';
        }
        field(15;"Territory Code";Code[10])
        {
            Caption = 'Territory Code';
            TableRelation = Territory;
        }
        field(16;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(17;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));
        }
        field(18;"Chain Name";Code[10])
        {
            Caption = 'Chain Name';
        }
        field(19;"Budgeted Amount";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Budgeted Amount';
        }
        field(20;"Credit Limit (LCY)";Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Credit Limit (LCY)';
        }
        field(21;"Customer Posting Group";Code[10])
        {
            Caption = 'Customer Posting Group';
            TableRelation = "Customer Posting Group";
        }
        field(22;"Currency Code";Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(23;"Customer Price Group";Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(24;"Language Code";Code[10])
        {
            Caption = 'Language Code';
            TableRelation = Language;
        }
        field(26;"Statistics Group";Integer)
        {
            Caption = 'Statistics Group';
        }
        field(27;"Payment Terms Code";Code[10])
        {
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
        }
        field(28;"Fin. Charge Terms Code";Code[10])
        {
            Caption = 'Fin. Charge Terms Code';
            TableRelation = "Finance Charge Terms";
        }
        field(29;"Salesperson Code";Code[10])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(30;"Shipment Method Code";Code[10])
        {
            Caption = 'Shipment Method Code';
            TableRelation = "Shipment Method";
        }
        field(31;"Shipping Agent Code";Code[10])
        {
            AccessByPermission = TableData 5790=R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(32;"Place of Export";Code[20])
        {
            Caption = 'Place of Export';
        }
        field(33;"Invoice Disc. Code";Code[20])
        {
            Caption = 'Invoice Disc. Code';
            TableRelation = Customer;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(34;"Customer Disc. Group";Code[20])
        {
            Caption = 'Customer Disc. Group';
            TableRelation = "Customer Discount Group";
        }
        field(35;"Country/Region Code";Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(36;"Collection Method";Code[20])
        {
            Caption = 'Collection Method';
        }
        field(37;Amount;Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
        }
        field(38;Comment;Boolean)
        {
            CalcFormula = Exist("Comment Line" WHERE ("Table Name"=CONST(Customer),
                                                      "No."=FIELD("No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(39;Blocked;Option)
        {
            Caption = 'Blocked';
            OptionCaption = ' ,Ship,Invoice,All';
            OptionMembers = " ",Ship,Invoice,All;
        }
        field(40;"Invoice Copies";Integer)
        {
            Caption = 'Invoice Copies';
        }
        field(41;"Last Statement No.";Integer)
        {
            Caption = 'Last Statement No.';
        }
        field(42;"Print Statements";Boolean)
        {
            Caption = 'Print Statements';
        }
        field(45;"Bill-to Customer No.";Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(46;Priority;Integer)
        {
            Caption = 'Priority';
        }
        field(47;"Payment Method Code";Code[10])
        {
            Caption = 'Payment Method Code';
            TableRelation = "Payment Method";

            trigger OnValidate()
            var
                PaymentMethod: Record "289";
            begin
            end;
        }
        field(54;"Last Date Modified";Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(55;"Date Filter";Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(56;"Global Dimension 1 Filter";Code[20])
        {
            CaptionClass = '1,3,1';
            Caption = 'Global Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(57;"Global Dimension 2 Filter";Code[20])
        {
            CaptionClass = '1,3,2';
            Caption = 'Global Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));
        }
        field(58;Balance;Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter"),
                                                                         "Entry Type"=FILTER("Initial Entry"),
                                                                         "Posting Date"=FIELD("Date Filter")));
            Caption = 'Balance';
            Editable = false;
            FieldClass = FlowField;
        }
        field(59;"Balance (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter"),
                                                                                 "Entry Type"=FILTER("Initial Entry"),
                                                                                 "Posting Date"=FIELD("Date Filter")));
            Caption = 'Balance (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60;"Net Change";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date"=FIELD("Date Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Net Change';
            Editable = false;
            FieldClass = FlowField;
        }
        field(61;"Net Change (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Posting Date"=FIELD("Date Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Net Change (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62;"Sales (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Cust. Ledger Entry"."Sales (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                        "Global Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                        "Global Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                        "Posting Date"=FIELD("Date Filter"),
                                                                        "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Sales (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63;"Profit (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Cust. Ledger Entry"."Profit (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                         "Global Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                         "Global Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date"=FIELD("Date Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Profit (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(64;"Inv. Discounts (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Cust. Ledger Entry"."Inv. Discount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                "Global Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                                "Global Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                                "Posting Date"=FIELD("Date Filter"),
                                                                                "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Inv. Discounts (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65;"Pmt. Discounts (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = -Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                  "Entry Type"=FILTER("Payment Discount"..'Payment Discount (VAT Adjustment)'),
                                                                                  "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                  "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                  "Posting Date"=FIELD("Date Filter"),
                                                                                  "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Pmt. Discounts (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(66;"Balance Due";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Customer No."=FIELD("No."),
                                                                         "Posting Date"=FIELD(UPPERLIMIT("Date Filter")),
                                                                         "Initial Entry Due Date"=FIELD("Date Filter"),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Balance Due';
            Editable = false;
            FieldClass = FlowField;
        }
        field(67;"Balance Due (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                 "Posting Date"=FIELD(UPPERLIMIT("Date Filter")),
                                                                                 "Initial Entry Due Date"=FIELD("Date Filter"),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Balance Due (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(69;Payments;Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = -Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Initial Document Type"=CONST(Payment),
                                                                          "Entry Type"=CONST("Initial Entry"),
                                                                          "Customer No."=FIELD("No."),
                                                                          "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                          "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                          "Posting Date"=FIELD("Date Filter"),
                                                                          "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Payments';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70;"Invoice Amounts";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Initial Document Type"=CONST(Invoice),
                                                                         "Entry Type"=CONST("Initial Entry"),
                                                                         "Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date"=FIELD("Date Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Invoice Amounts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(71;"Cr. Memo Amounts";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = -Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Initial Document Type"=CONST("Credit Memo"),
                                                                          "Entry Type"=CONST("Initial Entry"),
                                                                          "Customer No."=FIELD("No."),
                                                                          "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                          "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                          "Posting Date"=FIELD("Date Filter"),
                                                                          "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Cr. Memo Amounts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(72;"Finance Charge Memo Amounts";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Initial Document Type"=CONST("Finance Charge Memo"),
                                                                         "Entry Type"=CONST("Initial Entry"),
                                                                         "Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date"=FIELD("Date Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Finance Charge Memo Amounts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(74;"Payments (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = -Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Initial Document Type"=CONST(Payment),
                                                                                  "Entry Type"=CONST("Initial Entry"),
                                                                                  "Customer No."=FIELD("No."),
                                                                                  "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                  "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                  "Posting Date"=FIELD("Date Filter"),
                                                                                  "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Payments (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(75;"Inv. Amounts (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Initial Document Type"=CONST(Invoice),
                                                                                 "Entry Type"=CONST("Initial Entry"),
                                                                                 "Customer No."=FIELD("No."),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Posting Date"=FIELD("Date Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Inv. Amounts (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(76;"Cr. Memo Amounts (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = -Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Initial Document Type"=CONST("Credit Memo"),
                                                                                  "Entry Type"=CONST("Initial Entry"),
                                                                                  "Customer No."=FIELD("No."),
                                                                                  "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                  "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                  "Posting Date"=FIELD("Date Filter"),
                                                                                  "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Cr. Memo Amounts (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(77;"Fin. Charge Memo Amounts (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Initial Document Type"=CONST("Finance Charge Memo"),
                                                                                 "Entry Type"=CONST("Initial Entry"),
                                                                                 "Customer No."=FIELD("No."),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Posting Date"=FIELD("Date Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Fin. Charge Memo Amounts (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(78;"Outstanding Orders";Decimal)
        {
            AccessByPermission = TableData 110=R;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Sales Line"."Outstanding Amount" WHERE ("Document Type"=CONST(Order),
                                                                       "Bill-to Customer No."=FIELD("No."),
                                                                       "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                       "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                       "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Outstanding Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(79;"Shipped Not Invoiced";Decimal)
        {
            AccessByPermission = TableData 110=R;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Sales Line"."Shipped Not Invoiced" WHERE ("Document Type"=CONST(Order),
                                                                         "Bill-to Customer No."=FIELD("No."),
                                                                         "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                         "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Shipped Not Invoiced';
            Editable = false;
            FieldClass = FlowField;
        }
        field(80;"Application Method";Option)
        {
            Caption = 'Application Method';
            OptionCaption = 'Manual,Apply to Oldest';
            OptionMembers = Manual,"Apply to Oldest";
        }
        field(82;"Prices Including VAT";Boolean)
        {
            Caption = 'Prices Including VAT';
        }
        field(83;"Location Code";Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location WHERE ("Use As In-Transit"=CONST(false));
        }
        field(84;"Fax No.";Text[30])
        {
            Caption = 'Fax No.';
        }
        field(85;"Telex Answer Back";Text[20])
        {
            Caption = 'Telex Answer Back';
        }
        field(86;"VAT Registration No.";Text[20])
        {
            Caption = 'VAT Registration No.';

            trigger OnValidate()
            var
                VATRegNoFormat: Record "381";
                VATRegistrationLogMgt: Codeunit "249";
            begin
            end;
        }
        field(87;"Combine Shipments";Boolean)
        {
            AccessByPermission = TableData 110=R;
            Caption = 'Combine Shipments';
        }
        field(88;"Gen. Bus. Posting Group";Code[10])
        {
            Caption = 'Gen. Bus. Posting Group';
            TableRelation = "Gen. Business Posting Group";
        }
        field(89;Picture;BLOB)
        {
            Caption = 'Picture';
            Compressed = false;
            SubType = Bitmap;
        }
        field(90;GLN;Code[13])
        {
            Caption = 'GLN';
            Numeric = true;

            trigger OnValidate()
            var
                GLNCalculator: Codeunit "1607";
            begin
            end;
        }
        field(91;"Post Code";Code[20])
        {
            Caption = 'Post Code';
            TableRelation = IF ("Country/Region Code"=CONST()) "Post Code"
                            ELSE IF ("Country/Region Code"=FILTER(<>'')) "Post Code" WHERE ("Country/Region Code"=FIELD("Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(92;County;Text[30])
        {
            Caption = 'County';
        }
        field(97;"Debit Amount";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Debit Amount" WHERE ("Customer No."=FIELD("No."),
                                                                                 "Entry Type"=FILTER(<>Application),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Posting Date"=FIELD("Date Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Debit Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(98;"Credit Amount";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Credit Amount" WHERE ("Customer No."=FIELD("No."),
                                                                                  "Entry Type"=FILTER(<>Application),
                                                                                  "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                  "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                  "Posting Date"=FIELD("Date Filter"),
                                                                                  "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Credit Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(99;"Debit Amount (LCY)";Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Debit Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                       "Entry Type"=FILTER(<>Application),
                                                                                       "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                       "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                       "Posting Date"=FIELD("Date Filter"),
                                                                                       "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Debit Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100;"Credit Amount (LCY)";Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Credit Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                        "Entry Type"=FILTER(<>Application),
                                                                                        "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                        "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                        "Posting Date"=FIELD("Date Filter"),
                                                                                        "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Credit Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102;"E-Mail";Text[80])
        {
            Caption = 'Email';
            ExtendedDatatype = EMail;
        }
        field(103;"Home Page";Text[80])
        {
            Caption = 'Home Page';
            ExtendedDatatype = URL;
        }
        field(104;"Reminder Terms Code";Code[10])
        {
            Caption = 'Reminder Terms Code';
            TableRelation = "Reminder Terms";
        }
        field(105;"Reminder Amounts";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Initial Document Type"=CONST(Reminder),
                                                                         "Entry Type"=CONST("Initial Entry"),
                                                                         "Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date"=FIELD("Date Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Reminder Amounts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106;"Reminder Amounts (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Initial Document Type"=CONST(Reminder),
                                                                                 "Entry Type"=CONST("Initial Entry"),
                                                                                 "Customer No."=FIELD("No."),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Posting Date"=FIELD("Date Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Reminder Amounts (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107;"No. Series";Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(108;"Tax Area Code";Code[20])
        {
            Caption = 'Tax Area Code';
            TableRelation = "Tax Area";
        }
        field(109;"Tax Liable";Boolean)
        {
            Caption = 'Tax Liable';
        }
        field(110;"VAT Bus. Posting Group";Code[10])
        {
            Caption = 'VAT Bus. Posting Group';
            TableRelation = "VAT Business Posting Group";
        }
        field(111;"Currency Filter";Code[10])
        {
            Caption = 'Currency Filter';
            FieldClass = FlowFilter;
            TableRelation = Currency;
        }
        field(113;"Outstanding Orders (LCY)";Decimal)
        {
            AccessByPermission = TableData 110=R;
            AutoFormatType = 1;
            CalcFormula = Sum("Sales Line"."Outstanding Amount (LCY)" WHERE ("Document Type"=CONST(Order),
                                                                             "Bill-to Customer No."=FIELD("No."),
                                                                             "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                             "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                             "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Outstanding Orders (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(114;"Shipped Not Invoiced (LCY)";Decimal)
        {
            AccessByPermission = TableData 110=R;
            AutoFormatType = 1;
            CalcFormula = Sum("Sales Line"."Shipped Not Invoiced (LCY)" WHERE ("Document Type"=CONST(Order),
                                                                               "Bill-to Customer No."=FIELD("No."),
                                                                               "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                               "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                               "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Shipped Not Invoiced (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(115;Reserve;Option)
        {
            AccessByPermission = TableData 110=R;
            Caption = 'Reserve';
            InitValue = Optional;
            OptionCaption = 'Never,Optional,Always';
            OptionMembers = Never,Optional,Always;
        }
        field(116;"Block Payment Tolerance";Boolean)
        {
            Caption = 'Block Payment Tolerance';
        }
        field(117;"Pmt. Disc. Tolerance (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = -Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                  "Entry Type"=FILTER('Payment Discount Tolerance'|'Payment Discount Tolerance (VAT Adjustment)'|'Payment Discount Tolerance (VAT Excl.)'),
                                                                                  "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                  "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                  "Posting Date"=FIELD("Date Filter"),
                                                                                  "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Pmt. Disc. Tolerance (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(118;"Pmt. Tolerance (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = -Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Customer No."=FIELD("No."),
                                                                                  "Entry Type"=FILTER('Payment Tolerance'|'Payment Tolerance (VAT Adjustment)'|'Payment Tolerance (VAT Excl.)'),
                                                                                  "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                  "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                  "Posting Date"=FIELD("Date Filter"),
                                                                                  "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Pmt. Tolerance (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(119;"IC Partner Code";Code[20])
        {
            Caption = 'IC Partner Code';
            TableRelation = "IC Partner";

            trigger OnValidate()
            var
                CustLedgEntry: Record "Cust. Ledger Entry";
                AccountingPeriod: Record "Accounting Period";
                ICPartner: Record "413";
            begin
            end;
        }
        field(120;Refunds;Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Initial Document Type"=CONST(Refund),
                                                                         "Entry Type"=CONST("Initial Entry"),
                                                                         "Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date"=FIELD("Date Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Refunds';
            FieldClass = FlowField;
        }
        field(121;"Refunds (LCY)";Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Initial Document Type"=CONST(Refund),
                                                                                 "Entry Type"=CONST("Initial Entry"),
                                                                                 "Customer No."=FIELD("No."),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Posting Date"=FIELD("Date Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Refunds (LCY)';
            FieldClass = FlowField;
        }
        field(122;"Other Amounts";Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Initial Document Type"=CONST(" "),
                                                                         "Entry Type"=CONST("Initial Entry"),
                                                                         "Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date"=FIELD("Date Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Other Amounts';
            FieldClass = FlowField;
        }
        field(123;"Other Amounts (LCY)";Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Initial Document Type"=CONST(" "),
                                                                                 "Entry Type"=CONST("Initial Entry"),
                                                                                 "Customer No."=FIELD("No."),
                                                                                 "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Posting Date"=FIELD("Date Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Other Amounts (LCY)';
            FieldClass = FlowField;
        }
        field(124;"Prepayment %";Decimal)
        {
            Caption = 'Prepayment %';
            DecimalPlaces = 0:5;
            MaxValue = 100;
            MinValue = 0;
        }
        field(125;"Outstanding Invoices (LCY)";Decimal)
        {
            AccessByPermission = TableData 110=R;
            AutoFormatType = 1;
            CalcFormula = Sum("Sales Line"."Outstanding Amount (LCY)" WHERE ("Document Type"=CONST(Invoice),
                                                                             "Bill-to Customer No."=FIELD("No."),
                                                                             "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                             "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                             "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Outstanding Invoices (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(126;"Outstanding Invoices";Decimal)
        {
            AccessByPermission = TableData 110=R;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Sales Line"."Outstanding Amount" WHERE ("Document Type"=CONST(Invoice),
                                                                       "Bill-to Customer No."=FIELD("No."),
                                                                       "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                       "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                       "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Outstanding Invoices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(130;"Bill-to No. Of Archived Doc.";Integer)
        {
            CalcFormula = Count("Sales Header Archive" WHERE ("Document Type"=CONST(Order),
                                                              "Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-to No. Of Archived Doc.';
            FieldClass = FlowField;
        }
        field(131;"Sell-to No. Of Archived Doc.";Integer)
        {
            CalcFormula = Count("Sales Header Archive" WHERE ("Document Type"=CONST(Order),
                                                              "Sell-to Customer No."=FIELD("No.")));
            Caption = 'Sell-to No. Of Archived Doc.';
            FieldClass = FlowField;
        }
        field(132;"Partner Type";Option)
        {
            Caption = 'Partner Type';
            OptionCaption = ' ,Company,Person';
            OptionMembers = " ",Company,Person;
        }
        field(140;Image;Media)
        {
            Caption = 'Image';
            ExtendedDatatype = Person;
        }
        field(288;"Preferred Bank Account Code";Code[10])
        {
            Caption = 'Preferred Bank Account Code';
            TableRelation = "Customer Bank Account".Code WHERE ("Customer No."=FIELD("No."));
        }
        field(840;"Cash Flow Payment Terms Code";Code[10])
        {
            Caption = 'Cash Flow Payment Terms Code';
            TableRelation = "Payment Terms";
        }
        field(5049;"Primary Contact No.";Code[20])
        {
            Caption = 'Primary Contact No.';
            TableRelation = Contact;

            trigger OnLookup()
            var
                Cont: Record Contact;
                ContBusRel: Record "5054";
                TempCust: Record Customer temporary;
            begin
            end;

            trigger OnValidate()
            var
                Cont: Record Contact;
                ContBusRel: Record "5054";
            begin
            end;
        }
        field(5700;"Responsibility Center";Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center";
        }
        field(5750;"Shipping Advice";Option)
        {
            AccessByPermission = TableData 110=R;
            Caption = 'Shipping Advice';
            OptionCaption = 'Partial,Complete';
            OptionMembers = Partial,Complete;
        }
        field(5790;"Shipping Time";DateFormula)
        {
            AccessByPermission = TableData 5790=R;
            Caption = 'Shipping Time';
        }
        field(5792;"Shipping Agent Service Code";Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE ("Shipping Agent Code"=FIELD("Shipping Agent Code"));
        }
        field(5900;"Service Zone Code";Code[10])
        {
            Caption = 'Service Zone Code';
            TableRelation = "Service Zone";
        }
        field(5902;"Contract Gain/Loss Amount";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Contract Gain/Loss Entry".Amount WHERE ("Customer No."=FIELD("No."),
                                                                       "Ship-to Code"=FIELD("Ship-to Filter"),
                                                                       "Change Date"=FIELD("Date Filter")));
            Caption = 'Contract Gain/Loss Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5903;"Ship-to Filter";Code[10])
        {
            Caption = 'Ship-to Filter';
            FieldClass = FlowFilter;
            TableRelation = "Ship-to Address".Code WHERE ("Customer No."=FIELD("No."));
        }
        field(5910;"Outstanding Serv. Orders (LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Service Line"."Outstanding Amount (LCY)" WHERE ("Document Type"=CONST(Order),
                                                                               "Bill-to Customer No."=FIELD("No."),
                                                                               "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                               "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                               "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Outstanding Serv. Orders (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5911;"Serv Shipped Not Invoiced(LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Service Line"."Shipped Not Invoiced (LCY)" WHERE ("Document Type"=CONST(Order),
                                                                                 "Bill-to Customer No."=FIELD("No."),
                                                                                 "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                                 "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                                 "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Serv Shipped Not Invoiced(LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5912;"Outstanding Serv.Invoices(LCY)";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Service Line"."Outstanding Amount (LCY)" WHERE ("Document Type"=CONST(Invoice),
                                                                               "Bill-to Customer No."=FIELD("No."),
                                                                               "Shortcut Dimension 1 Code"=FIELD("Global Dimension 1 Filter"),
                                                                               "Shortcut Dimension 2 Code"=FIELD("Global Dimension 2 Filter"),
                                                                               "Currency Code"=FIELD("Currency Filter")));
            Caption = 'Outstanding Serv.Invoices(LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7001;"Allow Line Disc.";Boolean)
        {
            Caption = 'Allow Line Disc.';
            InitValue = true;
        }
        field(7171;"No. of Quotes";Integer)
        {
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST(Quote),
                                                      "Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Quotes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7172;"No. of Blanket Orders";Integer)
        {
            AccessByPermission = TableData 110=R;
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST("Blanket Order"),
                                                      "Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Blanket Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7173;"No. of Orders";Integer)
        {
            AccessByPermission = TableData 110=R;
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST(Order),
                                                      "Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7174;"No. of Invoices";Integer)
        {
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST(Invoice),
                                                      "Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Invoices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7175;"No. of Return Orders";Integer)
        {
            AccessByPermission = TableData 6660=R;
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST("Return Order"),
                                                      "Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Return Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7176;"No. of Credit Memos";Integer)
        {
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST("Credit Memo"),
                                                      "Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Credit Memos';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7177;"No. of Pstd. Shipments";Integer)
        {
            CalcFormula = Count("Sales Shipment Header" WHERE ("Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Pstd. Shipments';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7178;"No. of Pstd. Invoices";Integer)
        {
            CalcFormula = Count("Sales Invoice Header" WHERE ("Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Pstd. Invoices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7179;"No. of Pstd. Return Receipts";Integer)
        {
            CalcFormula = Count("Return Receipt Header" WHERE ("Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Pstd. Return Receipts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7180;"No. of Pstd. Credit Memos";Integer)
        {
            CalcFormula = Count("Sales Cr.Memo Header" WHERE ("Sell-to Customer No."=FIELD("No.")));
            Caption = 'No. of Pstd. Credit Memos';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7181;"No. of Ship-to Addresses";Integer)
        {
            CalcFormula = Count("Ship-to Address" WHERE ("Customer No."=FIELD("No.")));
            Caption = 'No. of Ship-to Addresses';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7182;"Bill-To No. of Quotes";Integer)
        {
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST(Quote),
                                                      "Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Quotes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7183;"Bill-To No. of Blanket Orders";Integer)
        {
            AccessByPermission = TableData 110=R;
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST("Blanket Order"),
                                                      "Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Blanket Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7184;"Bill-To No. of Orders";Integer)
        {
            AccessByPermission = TableData 110=R;
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST(Order),
                                                      "Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7185;"Bill-To No. of Invoices";Integer)
        {
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST(Invoice),
                                                      "Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Invoices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7186;"Bill-To No. of Return Orders";Integer)
        {
            AccessByPermission = TableData 6660=R;
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST("Return Order"),
                                                      "Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Return Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7187;"Bill-To No. of Credit Memos";Integer)
        {
            CalcFormula = Count("Sales Header" WHERE ("Document Type"=CONST("Credit Memo"),
                                                      "Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Credit Memos';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7188;"Bill-To No. of Pstd. Shipments";Integer)
        {
            CalcFormula = Count("Sales Shipment Header" WHERE ("Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Pstd. Shipments';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7189;"Bill-To No. of Pstd. Invoices";Integer)
        {
            CalcFormula = Count("Sales Invoice Header" WHERE ("Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Pstd. Invoices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7190;"Bill-To No. of Pstd. Return R.";Integer)
        {
            CalcFormula = Count("Return Receipt Header" WHERE ("Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Pstd. Return R.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7191;"Bill-To No. of Pstd. Cr. Memos";Integer)
        {
            CalcFormula = Count("Sales Cr.Memo Header" WHERE ("Bill-to Customer No."=FIELD("No.")));
            Caption = 'Bill-To No. of Pstd. Cr. Memos';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7600;"Base Calendar Code";Code[10])
        {
            Caption = 'Base Calendar Code';
            TableRelation = "Base Calendar";
        }
        field(7601;"Copy Sell-to Addr. to Qte From";Option)
        {
            AccessByPermission = TableData 5050=R;
            Caption = 'Copy Sell-to Addr. to Qte From';
            OptionCaption = 'Company,Person';
            OptionMembers = Company,Person;
        }
        field(53074;test;Text[30])
        {
        }
        field(63000;Gender;Option)
        {
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(63001;"Date Of Birth";Date)
        {
        }
        field(63002;Age;Decimal)
        {
        }
        field(63003;"Marital Status";Option)
        {
            OptionMembers = Single,Married,Divorced,Deceased;
        }
        field(63004;"Blood Group";Text[30])
        {
        }
        field(63005;Weight;Decimal)
        {
        }
        field(63006;Height;Decimal)
        {
        }
        field(63007;Religion;Code[50])
        {
            Caption = 'Religions';
            TableRelation = Religion;
        }
        field(63008;Citizenship;Text[30])
        {
        }
        field(63009;"Payments By";Code[20])
        {
            TableRelation = "Payment By".Code;
        }
        field(63010;"Student Type";Code[20])
        {
            TableRelation = "Student Types".Code;
        }
        field(63011;"ID No";Code[30])
        {
        }
        field(63012;"Date Registered";Date)
        {
        }
        field(63013;"Membership No";Text[100])
        {
        }
        field(63014;"Customer Type";Option)
        {
            OptionCaption = 'Customer,Student';
            OptionMembers = Customer,Student;
        }
        field(63015;"Birth Cert";Code[30])
        {
        }
        field(63016;"UNISA No";Code[30])
        {
        }
        field(63017;"Opening Balance";Decimal)
        {
        }
        field(63018;"Old Student Code";Code[20])
        {
        }
        field(63019;"Name 3";Text[100])
        {
        }
        field(63020;Status;Option)
        {
            OptionCaption = 'Registration,Current,Alluminae,Dropped,DeRegister,Discplinary,Leave,Discontinued,Deceased,Recess,Provisional';
            OptionMembers = Registration,Current,Alluminae,Dropped,DeRegister,Discplinary,Leave,Discontinued,Deceased,Recess,Provisional;
        }
        field(63021;"Total Billed";Decimal)
        {
            CalcFormula = Sum("Student Charges".Amount WHERE ("Student No."=FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(63022;"Library Code";Code[20])
        {
        }
        field(63023;"JKUAT No";Code[30])
        {
        }
        field(63024;"KNEC No";Code[30])
        {
        }
        field(63025;"Passport No";Code[30])
        {
        }
        field(63026;"Total Paid";Decimal)
        {
            CalcFormula = Sum("Student Charges"."Amount Paid" WHERE ("Student No."=FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(63027;"New Date";Date)
        {
        }
        field(63028;"New Receipt Date";Date)
        {
        }
        field(63029;"Receipt No.";Code[20])
        {
            TableRelation = Receipt."Receipt No." WHERE ("Student No."=FIELD("No."));
        }
        field(63030;"No. Of Receipts";Integer)
        {
            CalcFormula = Count(Receipt WHERE ("Student No."=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63031;"From Entry";Text[50])
        {
            FieldClass = FlowFilter;
            TableRelation = "Cust. Ledger Entry"."Entry No." WHERE ("Customer No."=FIELD("No."));
        }
        field(63032;"To Entry";Text[30])
        {
            FieldClass = FlowFilter;
            TableRelation = "Cust. Ledger Entry"."Entry No." WHERE ("Customer No."=FIELD("No."));
        }
        field(63033;"Student Balance";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter"),
                                                                         "Posting Date"=FIELD("Date Filter")));
            Caption = 'Balance';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63034;"Confirmed Ok";Boolean)
        {

            trigger OnValidate()
            begin
                "User ID":=USERID;
            end;
        }
        field(63035;"User ID";Code[20])
        {
        }
        field(63036;"No Of Receipts2";Integer)
        {
            CalcFormula = Count(Receipt WHERE ("Student No."=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63037;"No Of Charges";Integer)
        {
            CalcFormula = Count("Student Charges" WHERE ("Student No."=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63038;"Library Membership";Option)
        {
            OptionCaption = 'DIP IT,BSC IT,IMIS,KATC,CPACPS,ACCA,ABE,UNISA,BCOM,TEACHING STAFF,DIRECTORS,ADMIN STAFF,BR MATHS,IT,PACKAGES,DCEDHM';
            OptionMembers = "DIP IT","BSC IT",IMIS,KATC,CPACPS,ACCA,ABE,UNISA,BCOM,"TEACHING STAFF",DIRECTORS,"ADMIN STAFF","BR MATHS",IT,PACKAGES,DCEDHM;
        }
        field(63039;libsecurity;Text[30])
        {
        }
        field(63040;"Can Use Library";Boolean)
        {
        }
        field(63041;"Lib Membership";Text[30])
        {
        }
        field(63042;"No Of Reversals";Integer)
        {
            CalcFormula = Count("Cust. Ledger Entry" WHERE ("Customer No."=FIELD("No."),
                                                            Reversed=CONST(true)));
            FieldClass = FlowField;
        }
        field(63043;"Document No. Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Cust. Ledger Entry"."Document No.";
        }
        field(63044;"Student Balance2";Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Customer No."=FIELD("No."),
                                                                         "Initial Entry Global Dim. 1"=FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2"=FIELD("Global Dimension 2 Filter"),
                                                                         "Currency Code"=FIELD("Currency Filter"),
                                                                         "Posting Date"=FIELD("Date Filter")));
            Caption = 'Balance';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63045;"R Balance";Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE ("Customer No."=FIELD("No."),
                                                                         "Posting Date"=FIELD("Date Filter")));
            Caption = 'Balance (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63046;"Semester Filter";Code[20])
        {
            CalcFormula = Lookup("Course Registration".Semester WHERE ("Student No."=FIELD("No.")));
            FieldClass = FlowField;
            TableRelation = Semester.Code;
        }
        field(63047;"Staff No.";Code[20])
        {
        }
        field(63048;"Caution Money Refunded";Boolean)
        {
        }
        field(63049;"Caution Money Refund Date";Date)
        {
        }
        field(63050;"KCAU No";Code[30])
        {
            Caption = 'Application No.';
            TableRelation = "Admission Form Header"."Admission No.";
        }
        field(63051;"Allow Modify";Boolean)
        {
        }
        field(63052;PhoneNo2;Text[30])
        {
        }
        field(63053;KCACourseFilter;Code[50])
        {
            FieldClass = FlowFilter;
            TableRelation = "Course Registration".Programme;
        }
        field(63054;"Programme Filter";Code[150])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
            ValidateTableRelation = true;
        }
        field(63055;"Stage Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD("Programme Filter"));
            ValidateTableRelation = true;
        }
        field(63056;SemesterFilter;Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE ("Programme Code"=FIELD("Programme Filter"));
        }
        field(63057;"Intake Period";Code[20])
        {
            TableRelation = Intake.Code;
        }
        field(63058;Intake;Code[20])
        {
            TableRelation = "Registration Intake".Intake;
        }
        field(63059;"New Student";Boolean)
        {
        }
        field(63060;"Current Student";Boolean)
        {
        }
        field(63061;"Total New";Integer)
        {
            CalcFormula = Count(Customer WHERE ("New Student"=CONST(true)));
            FieldClass = FlowField;
        }
        field(63062;"Total Current";Integer)
        {
            CalcFormula = Count(Customer WHERE ("Current Student"=CONST(true)));
            FieldClass = FlowField;
        }
        field(63063;"Total Current and not New";Integer)
        {
            CalcFormula = Count(Customer WHERE ("New Student"=CONST(false),
                                                "Current Student"=CONST(true)));
            FieldClass = FlowField;
        }
        field(63064;"Application No";Code[20])
        {
            CalcFormula = Lookup("Admission Form Header"."Application No." WHERE ("Registration No"=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63065;"Student Programme";Code[20])
        {
            CalcFormula = Lookup("Course Registration".Programme WHERE ("Student No."=FIELD("No."),
                                                                        "Registration Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
            TableRelation = Programme.Code;
        }
        field(63066;"Leave Form";Date)
        {
        }
        field(63067;"Leave To";Date)
        {
        }
        field(63068;"Allow Class";Boolean)
        {
        }
        field(63069;"Allow Exam";Boolean)
        {
        }
        field(63070;"Student Cohort";Code[20])
        {
            CalcFormula = Lookup("Application Form Header".Cohort WHERE ("Application No."=FIELD("Application No")));
            FieldClass = FlowField;
        }
        field(63071;"Dropped Date";Date)
        {
        }
        field(63072;"Applicant Charges";Decimal)
        {
            CalcFormula = Sum("Application Receipt".Amount WHERE (Application=FIELD("Application No"),
                                                                  Posted=CONST(true)));
            FieldClass = FlowField;
        }
        field(63073;"Registered Courses";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE ("Student No."=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63074;"Current Admission No";Code[50])
        {
            CalcFormula = Lookup("Course Registration"."Admission No." WHERE ("Student No."=FIELD("No."),
                                                                              "Admission No."=FILTER(<>'')));
            FieldClass = FlowField;
        }
        field(63075;"Student Stage";Code[20])
        {
            CalcFormula = Lookup("Course Registration".Stage WHERE ("Student No."=FIELD("No."),
                                                                    "Registration Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(63076;Programme;Code[20])
        {
            CalcFormula = Lookup("Course Registration".Programme WHERE ("Student No."=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63078;"Intake Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Intake.Code;
        }
        field(63079;"Blank Admission Nos";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE ("Admission No."=FILTER('')));
            FieldClass = FlowField;
        }
        field(63080;Password;Text[250])
        {
        }
        field(63081;"Confirmation Code";Text[250])
        {
        }
        field(63082;"Student Type Filter";Option)
        {
            FieldClass = FlowFilter;
            OptionCaption = 'Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = "Full Time","Part Time","Distance Learning",Weekend;
        }
        field(63083;"Unit Filter";Code[20])
        {
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD("Programme Filter"),
                                                          "Stage Code"=FIELD("Stage Filter"));
        }
        field(63084;"Admitted With Exemption";Boolean)
        {
        }
        field(63085;"Lock Online Application";Boolean)
        {
        }
        field(63086;"Reg Counter";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE ("Student No."=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63087;"Exam Period Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Exam Periods".Code;
        }
        field(63088;"Fees Type";Code[20])
        {
            TableRelation = "Fees Types".Code WHERE (Code=FIELD("Fees Type"));
        }
        field(63089;"Trans Count";Integer)
        {
            CalcFormula = Count("Cust. Ledger Entry" WHERE ("Customer No."=FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63090;"Open Count";Integer)
        {
            CalcFormula = Count("Cust. Ledger Entry" WHERE ("Customer No."=FIELD("No."),
                                                            "Journal Batch Name"=FILTER('REP4|REP6|REP7|STUDPAY.')));
            FieldClass = FlowField;
        }
        field(63091;"Aging Audit";Boolean)
        {
        }
        field(63092;"In Aging";Boolean)
        {
        }
        field(63093;"Former School";Code[20])
        {
            CalcFormula = Lookup("Application Form Header"."Former School" WHERE ("Application No."=FIELD("Application No")));
            FieldClass = FlowField;
        }
        field(63094;"Cleared for Graduation";Boolean)
        {
        }
        field(63095;"Graduation Period";Code[20])
        {
            TableRelation = "Exam Periods".Code;
        }
        field(63096;"Units Cleared";Integer)
        {
        }
        field(63097;"Lock Supp Registration";Boolean)
        {
        }
        field(63098;"Exempted Units";Integer)
        {
            CalcFormula = Count("Student Units Exemptions" WHERE ("Student No."=FIELD("No."),
                                                                  Programme=FIELD("Programme Filter")));
            FieldClass = FlowField;
        }
        field(63099;"Cleared Programme";Code[20])
        {
            TableRelation = Programme.Code;
        }
        field(63100;Award;Code[100])
        {
        }
        field(63101;"Allow Entrance From";Date)
        {
        }
        field(63102;"Allow Entrance To";Date)
        {
        }
        field(63103;SmartRead;Code[20])
        {
            InitValue = 'Y';
        }
        field(63104;"Smart Card No";Code[20])
        {
        }
        field(63105;"Programe Option";Code[20])
        {
            TableRelation = "Programme Options".Code WHERE ("Programme Code"=FIELD("Cleared Programme"));
        }
        field(63106;"Block Oline Access";Boolean)
        {
        }
        field(63107;"PIN of customer";Text[50])
        {
        }
        field(63108;"County Code";Code[20])
        {
            TableRelation = "Application Setup County".Code;
        }
        field(63109;"Reg Count In Curr Sem";Integer)
        {
            CalcFormula = Count("Course Registration" WHERE ("Student No."=FIELD("No."),
                                                             Semester=FILTER('TRIM3 15'),
                                                             Reversed=CONST(false)));
            FieldClass = FlowField;
        }
        field(63110;"Graduation Cleared Date";Date)
        {
            NotBlank = true;
        }
        field(63111;"Graduation Cleared By";Code[20])
        {
        }
        field(63112;"Government Sponsered?";Boolean)
        {
        }
        field(63113;"Helb Number";Code[30])
        {
        }
        field(63114;"Programme Stage";Code[20])
        {
            NotBlank = false;
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD(Programme));
        }
        field(63115;"Student Type 2";Option)
        {
            OptionCaption = ' ,Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = " ","Full Time","Part Time","Distance Learning",Weekend;
        }
        field(63116;"Cleared by Finance";Boolean)
        {

            trigger OnValidate()
            begin
                "Finance Clearance By":=USERID;
                "Finance Clearance Date":=TODAY;
            end;
        }
        field(63117;"Finance Clearance By";Code[30])
        {
            Editable = false;
        }
        field(63118;"Finance Clearance Date";Date)
        {
            Editable = false;
        }
        field(63119;"Allow Tri Sem";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(63120;"Report Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Reported,Transfered,Defered';
            OptionMembers = " ",Reported,Transfered,Defered;
        }
        field(63121;"Disability Status";Option)
        {
            OptionCaption = ' ,No,true';
            OptionMembers = " ",No,Yes;
        }
        field(63122;"KCA Email";Text[70])
        {
        }
        field(63123;"Allow Print Exam Card";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(63124;"Cleared By";Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";
        }
        field(63125;"Bar Code";BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(63126;"BioStar Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Enabled,Disabled';
            OptionMembers = " ",Enabled,Disabled;
        }
        field(63127;"BioStar Response";Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"No.")
        {
        }
        key(Key2;"Search Name","Customer Type")
        {
        }
        key(Key3;"Customer Posting Group")
        {
        }
        key(Key4;"Currency Code")
        {
        }
        key(Key5;"Country/Region Code")
        {
        }
        key(Key6;"Gen. Bus. Posting Group")
        {
        }
        key(Key7;Name,Address,City)
        {
        }
        key(Key8;"VAT Registration No.")
        {
        }
        key(Key9;Name)
        {
        }
        key(Key10;City)
        {
        }
        key(Key11;"Post Code")
        {
        }
        key(Key12;"Phone No.")
        {
        }
        key(Key13;Contact)
        {
        }
        key(Key14;Award)
        {
        }
        key(Key15;"Lib Membership","No.")
        {
        }
        key(Key16;"Global Dimension 1 Code")
        {
        }
        key(Key17;"Global Dimension 2 Code","No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"No.",Name,City,"Post Code","Phone No.",Contact)
        {
        }
        fieldgroup(Brick;"No.",Name,"Balance (LCY)",Contact,"Balance Due (LCY)",Image)
        {
        }
    }

    trigger OnDelete()
    var
        CampaignTargetGr: Record "7030";
        ContactBusRel: Record "5054";
        Job: Record "167";
      //todo  SocialListeningSearchTopic: Record "871";
        StdCustSalesCode: Record "172";
        CustomReportSelection: Record "9657";
        MyCustomer: Record "9150";
        ServHeader: Record "5900";
        CampaignTargetGrMgmt: Codeunit "7030";
        VATRegistrationLogMgt: Codeunit "249";
    begin
    end;

    trigger OnInsert()
    var
        DocumentNoVisibility: Codeunit "1400";
    begin
    end;

    var
        Text000: Label 'You cannot delete %1 %2 because there is at least one outstanding Sales %3 for this customer.';
        Text002: Label 'Do you wish to create a contact for %1 %2?';
        SalesSetup: Record "311";
        CommentLine: Record "97";
        SalesOrderLine: Record "37";
        CustBankAcc: Record "Customer Bank Account";
        ShipToAddr: Record "222";
        PostCode: Record "225";
        GenBusPostingGrp: Record "250";
        ShippingAgentService: Record "5790";
       //todo ItemCrossReference: Record "5717";
        RMSetup: Record "5079";
        SalesPrice: Record "7002";
        SalesLineDisc: Record "7004";
        SalesPrepmtPct: Record "459";
        ServContract: Record "5965";
        ServiceItem: Record "5940";
        PaymentToleranceMgt: Codeunit "426";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        MoveEntries: Codeunit "361";
        UpdateContFromCust: Codeunit "5056";
        DimMgt: Codeunit "408";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        InsertFromContact: Boolean;
        Text003: Label 'Contact %1 %2 is not related to customer %3 %4.';
        Text004: Label 'post';
        Text005: Label 'create';
        Text006: Label 'You cannot %1 this type of document when Customer %2 is blocked with type %3';
        Text007: Label 'You cannot delete %1 %2 because there is at least one not cancelled Service Contract for this customer.';
        Text008: Label 'Deleting the %1 %2 will cause the %3 to be deleted for the associated Service Items. Do you want to continue?';
        Text009: Label 'Cannot delete customer.';
        Text010: Label 'The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3. Enter another code.';
        Text011: Label 'Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?';
        Text012: Label 'You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.';
        Text013: Label 'You cannot delete %1 %2 because there is at least one outstanding Service %3 for this customer.';
        Text014: Label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';
        Text015: Label 'You cannot delete %1 %2 because there is at least one %3 associated to this customer.';
        AllowPaymentToleranceQst: Label 'Do you want to allow payment tolerance for entries that are currently open?';
        RemovePaymentRoleranceQst: Label 'Do you want to remove payment tolerance from entries that are currently open?';
        CreateNewCustTxt: Label 'Create a new customer card for %1', Comment='%1 is the name to be used to create the customer. ';
        SelectCustErr: Label 'You must select an existing customer.';
        CustNotRegisteredTxt: Label 'This customer is not registered. To continue, choose one of the following options:';
        SelectCustTxt: Label 'Select an existing customer';
        InsertFromTemplate: Boolean;
        LookupRequested: Boolean;
        Cust: Record Customer;
        GenSetUp: Record "General Set-Up";
        EducationHistory: Record "51523081";
        StudentGuardian: Record "51523082";
        StudentKin: Record "51523080";
        EnrollmentNextofKin: Record "51523192";
        CourseRegistration: Record "Course Registration";
        Enrollment: Record "51523156";
        PictureExists: Boolean;
        StudentRec: Record Customer;
        AppReceipts: Record "Application Receipt";
        CReg: Record "Course Registration";
        PaymentBy: Record "51523087";
        CardRegisterRec: Record "Card Register";
      //todo  CardRegistrationCu: Codeunit "Course Registration2";
        ExamCardEx: Record "Exam Exemption Remarks";

    procedure AssistEdit(OldCust: Record Customer): Boolean
    var
        Cust: Record Customer;
    begin
    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer;var ShortcutDimCode: Code[20])
    begin
    end;

    procedure ShowContact()
    var
        ContBusRel: Record "5054";
        Cont: Record Contact;
        OfficeContact: Record Contact;
        OfficeMgt: Codeunit "1630";
    begin
    end;

    procedure SetInsertFromContact(FromContact: Boolean)
    begin
    end;

    procedure CheckBlockedCustOnDocs(Cust2: Record Customer;DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";Shipment: Boolean;Transaction: Boolean)
    begin
    end;

    procedure CheckBlockedCustOnJnls(Cust2: Record Customer;DocType: Option " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;Transaction: Boolean)
    begin
    end;

    procedure CustBlockedErrorMessage(Cust2: Record Customer;Transaction: Boolean)
    var
        "Action": Text[30];
    begin
    end;

    procedure DisplayMap()
    var
        MapPoint: Record "800";
        MapMgt: Codeunit "802";
    begin
    end;

    procedure GetTotalAmountLCY(): Decimal
    begin
    end;

    procedure GetTotalAmountLCYUI(): Decimal
    begin
    end;

    local procedure GetTotalAmountLCYCommon(): Decimal
    var
        SalesLine: Record "37";
        ServiceLine: Record "5902";
        SalesOutstandingAmountFromShipment: Decimal;
        ServOutstandingAmountFromShipment: Decimal;
        InvoicedPrepmtAmountLCY: Decimal;
    begin
    end;

    procedure GetSalesLCY(): Decimal
    var
        CustomerSalesYTD: Record Customer;
        AccountingPeriod: Record "Accounting Period";
        StartDate: Date;
        EndDate: Date;
    begin
    end;

    procedure CalcAvailableCredit(): Decimal
    begin
    end;

    procedure CalcAvailableCreditUI(): Decimal
    begin
    end;

    local procedure CalcAvailableCreditCommon(CalledFromUI: Boolean): Decimal
    begin
    end;

    procedure CalcOverdueBalance() OverDueBalance: Decimal
    var
        [SecurityFiltering(SecurityFilter::Filtered)]CustLedgEntryRemainAmtQuery: Query "21";
    begin
    end;

    procedure GetLegalEntityType(): Text
    begin
        EXIT(FORMAT("Partner Type"));
    end;

    procedure GetLegalEntityTypeLbl(): Text
    begin
        EXIT(FIELDCAPTION("Partner Type"));
    end;

    procedure SetStyle(): Text
    begin
        IF CalcAvailableCredit < 0 THEN
          EXIT('Unfavorable');
        EXIT('');
    end;

    procedure HasValidDDMandate(Date: Date): Boolean
    var
        SEPADirectDebitMandate: Record "1230";
    begin
    end;

    procedure GetInvoicedPrepmtAmountLCY(): Decimal
    var
        SalesLine: Record "37";
    begin
    end;

    procedure CalcCreditLimitLCYExpendedPct(): Decimal
    begin
    end;

    procedure CreateAndShowNewInvoice()
    var
        SalesHeader: Record "36";
    begin
    end;

    procedure CreateAndShowNewOrder()
    var
        SalesHeader: Record "36";
    begin
    end;

    procedure CreateAndShowNewCreditMemo()
    var
        SalesHeader: Record "36";
    begin
    end;

    procedure CreateAndShowNewQuote()
    var
        SalesHeader: Record "36";
    begin
    end;

    local procedure UpdatePaymentTolerance(UseDialog: Boolean)
    begin
    end;

    procedure GetBillToCustomerNo(): Code[20]
    begin
    end;

    procedure HasAddress(): Boolean
    begin
    end;

    procedure GetCustNo(CustomerText: Text): Text
    begin
    end;

    procedure GetCustNoOpenCard(CustomerText: Text;ShowCustomerCard: Boolean): Code[20]
    var
        Customer: Record Customer;
        CustomerNo: Code[20];
        CustomerWithoutQuote: Text;
        CustomerFilterFromStart: Text;
        CustomerFilterContains: Text;
    begin
    end;

    local procedure MarkCustomersWithSimilarName(var Customer: Record Customer;CustomerText: Text)
    var
        TypeHelper: Codeunit "10";
        CustomerCount: Integer;
        CustomerTextLenght: Integer;
        Treshold: Integer;
    begin
    end;

    local procedure CreateNewCustomer(CustomerName: Text[50];ShowCustomerCard: Boolean): Code[20]
    var
        Customer: Record Customer;
       //todo MiniCustomerTemplate: Record "1300";
        CustomerCard: Page "21";
    begin
    end;

    local procedure PickCustomer(var Customer: Record Customer): Code[20]
    var
        CustomerList: Page "22";
    begin
    end;

    procedure OpenCustomerLedgerEntries(FilterOnDueEntries: Boolean)
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
    end;

    procedure SetInsertFromTemplate(FromTemplate: Boolean)
    begin
        InsertFromTemplate := FromTemplate;
    end;

    procedure IsLookupRequested() Result: Boolean
    begin
    end;

    local procedure "*************"()
    begin
    end;

    procedure ShowLineComments()
    var
        CRegCommentLine: Record "Exam Exemption Remarks";
        CRegCommentSheet: Page "51523474";
    begin
    end;
}

