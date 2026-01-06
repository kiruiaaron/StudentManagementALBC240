
    
table 51523256 Bidders
{

    fields
    {
        field(1;"Ref No.";Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Procurement Request";
        }
        field(2;Name;Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Physical Address";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Postal Address";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5;City;Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6;"E-mail";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Telephone No";Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8;"Mobile No";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Contact Person";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10;"KBA Bank Code";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11;"KBA Branch Code";Code[3])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Bank account No";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13;Category;Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(14;"Fiscal Year";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(15;Selected;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Pre Qualified";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(17;"Tender Amount";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18;"Bid Security Amount";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19;"No. of Copies Submitted";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20;"Bid Expiry Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(21;"Proceed to Tech Evaluation";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(22;"Fixed Asset No";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(23;"Cheque No";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(24;Response;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Offer,Regret,No Bid';
            OptionMembers = Offer,Regret,"No Bid";
        }
        field(25;"Tender Doc Receipt Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(26;"Receipt No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(27;"Technical Marks Awarded";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(28;"Financial Marks Awarded";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(29;Successful;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(30;Supplier;Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor;
        }
    }

    keys
    {
        key(Key1;"Ref No.")
        {
        }
    }

    fieldgroups
    {
    }
}

