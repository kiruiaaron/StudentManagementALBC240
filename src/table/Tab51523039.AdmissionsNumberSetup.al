    
table 51523039 "Admissions Number Setup"
{

    fields
    {
        field(1;Degree;Code[20])
        {
            Description = 'Stores the code to the degree';
            TableRelation = Programme.Code;
        }
        field(2;"Degree Name";Text[200])
        {
            CalcFormula = Lookup(Programme.Description WHERE (Code=FIELD(Degree)));
            Description = 'Stores the name of the degree';
            FieldClass = FlowField;
        }
        field(3;Prefix;Code[20])
        {
            Description = 'Stores the prefix of the code in the database';
        }
        field(4;"No. Series";Code[20])
        {
            Description = 'Stores the numbering series for the code in the database';
            TableRelation = "No. Series".Code;
        }
        field(5;Year;Code[20])
        {
            Description = 'Stores the year in the database';
        }
        field(6;Campus;Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(7;"Provisional Admission";Boolean)
        {
        }
        field(8;"End of Provisional";Date)
        {
        }
    }

    keys
    {
        key(Key1;Degree,Campus)
        {
        }
    }

    fieldgroups
    {
    }
}

