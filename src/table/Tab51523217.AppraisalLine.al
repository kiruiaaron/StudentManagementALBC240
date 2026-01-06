
    
table 51523217 "Appraisal Line"
{

    fields
    {
        field(1;"Employee No";Code[20])
        {
            TableRelation = Employee;
        }
        field(2;"Appraisal Category";Code[20])
        {
        }
        field(3;"Appraisal Period";Code[20])
        {
        }
        field(4;Objective;Text[120])
        {
            NotBlank = true;
        }
        field(5;"No.";Code[20])
        {
            NotBlank = true;
        }
        field(6;Measure;Text[250])
        {
        }
        field(7;"Agreed Target Date";Text[100])
        {
        }
        field(8;Weighting;Integer)
        {
        }
        field(9;"Review Comments/ Achievements";Text[250])
        {
        }
        field(10;"Weighting(%)";Decimal)
        {
        }
        field(11;"Job ID";Code[20])
        {
        }
        field(12;"Line No";Integer)
        {
        }
        field(13;"Appraiser's Comments";Text[150])
        {

            trigger OnValidate()
            begin
                 "Date of Super Review":=TODAY;
            end;
        }
        field(14;"Appraisee's comments";Text[150])
        {

            trigger OnValidate()
            begin
                "Date of Individual Review":=TODAY;
            end;
        }
        field(15;Description;Text[80])
        {
        }
        field(16;"Appraisal Heading Type";Option)
        {
            OptionCaption = ' ,Finance and Accounting,Project Management,HR Management,Administration';
            OptionMembers = " ","Finance and Accounting","Project Management","HR Management",Administration;
        }
        field(17;"Appraisal Header";Text[50])
        {
            TableRelation = "Appraisal Format Header";
        }
        field(18;Bold;Boolean)
        {
        }
        field(19;"Appraisal No";Code[20])
        {
        }
        field(20;"New No.";Integer)
        {
            AutoIncrement = true;
        }
        field(21;"Appraisal Type";Text[30])
        {
        }
        field(22;"Strategic Perspective";Option)
        {
            OptionCaption = 'Financial,Stakeholder,Internal Business Process,Learning and Growth';
            OptionMembers = Financial,Stakeholder,"Internal Business Process","Learning and Growth";
        }
        field(23;"Ind Performance Ratings(%)";Decimal)
        {

            trigger OnValidate()
            begin
                /*TESTFIELD("Weighting(%)");
                "Weighted Ratings(%)":=("Performance Ratings(%)"/100)*"Weighting(%)";
                 */
                
                "Date of Individual Review":=TODAY;

            end;
        }
        field(24;"Super Performance  Ratings(%)";Decimal)
        {

            trigger OnValidate()
            begin
                 "Date of Super Review":=TODAY;
            end;
        }
        field(25;"Appraisal Year";Code[20])
        {
        }
        field(26;"Resources Required";Text[250])
        {
        }
        field(27;"Date of Individual Review";Date)
        {
        }
        field(28;"Date of Super Review";Date)
        {
        }
        field(29;"Ind Rating Code";Code[10])
        {

            trigger OnValidate()
            begin
                /*IF ScaleRating.GET("Ind Rating Code") THEN
                "Ind Performance Ratings(%)":=ScaleRating.Rate
                ELSE
                "Ind Performance Ratings(%)":=0;
                */

            end;
        }
        field(30;"Sup Rating Code";Code[10])
        {

            trigger OnValidate()
            begin
                /*IF ScaleRating.GET("Ind Rating Code") THEN
                "Super Performance  Ratings(%)":=ScaleRating.Rate
                ELSE
                "Super Performance  Ratings(%)":=0;
                */

            end;
        }
    }

    keys
    {
        key(Key1;"Appraisal No","Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

