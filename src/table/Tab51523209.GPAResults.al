table 51523209 "GPA Results"
{
    DrillDownPageID = 51523332;
    LookupPageID = 51523332;

    fields
    {
        field(1;"Student No";Code[20])
        {
            Editable = false;
        }
        field(2;"Unit Code";Code[20])
        {
            Editable = false;
        }
        field(3;Description;Text[200])
        {
        }
        field(4;Semester;Code[20])
        {
            Editable = false;
        }
        field(5;Programme;Code[20])
        {
            Editable = false;
        }
        field(6;"Credit Hours";Decimal)
        {
            Editable = false;
        }
        field(7;Grade;Code[30])
        {
            Editable = false;
        }
        field(8;Points;Decimal)
        {
            Editable = false;
        }
        field(9;"Year Option";Option)
        {
            Editable = false;
            OptionCaption = 'Year 1,Year 2,Year 3,Year 4';
            OptionMembers = "Year 1","Year 2","Year 3","Year 4";
        }
        field(10;"Start Period";Code[20])
        {
            Editable = false;
        }
        field(11;"End Period";Code[20])
        {
            Editable = false;
        }
        field(12;"Start Year";Code[10])
        {
            Editable = false;
        }
        field(13;"End Year";Code[10])
        {
            Editable = false;
        }
        field(14;"Academic Year";Code[10])
        {
            TableRelation = "Academic Year";

            trigger OnValidate()
            begin
                /*//IF SemRec.GET("GPA Results".Semester) THEN
                ProgSem.RESET;
                ProgSem.SETRANGE(ProgSem."Programme Code","GPA Results".Programme);
                ProgSem.SETRANGE(ProgSem.Semester,"GPA Results".Semester);
                IF ProgSem.FIND('-') THEN BEGIN*/
                
                IF GAcadYear.GET("Academic Year") THEN BEGIN
                
                  //MESSAGE(FORMAT("GPA Results".Semester));
                
                       PeriodMonth:=DATE2DMY(GAcadYear.From,2);
                       PeriodYear:=DATE2DMY(GAcadYear.From,3);
                       PeriodMonth1:=DATE2DMY(GAcadYear."To",2);
                       PeriodYear1:=DATE2DMY(GAcadYear."To",3);
                
                       IF PeriodMonth = 1 THEN
                       PeriodFromDesc:='JANUARY';
                       IF PeriodMonth1 = 1 THEN
                       PeriodToDesc:='JANUARY';
                
                       IF PeriodMonth = 2 THEN
                       PeriodFromDesc:='FEBRUARY';
                       IF PeriodMonth1 = 2 THEN
                       PeriodToDesc:='FEBRUARY';
                
                       IF PeriodMonth = 3 THEN
                       PeriodFromDesc:='MARCH';
                       IF PeriodMonth1 = 3 THEN
                       PeriodToDesc:='MARCH';
                
                       IF PeriodMonth = 4 THEN
                       PeriodFromDesc:='APRIL';
                       IF PeriodMonth1 = 4 THEN
                       PeriodToDesc:='APRIL';
                
                       IF PeriodMonth = 5 THEN
                       PeriodFromDesc:='MAY';
                       IF PeriodMonth1 = 5 THEN
                       PeriodToDesc:='MAY';
                
                       IF PeriodMonth = 6 THEN
                       PeriodFromDesc:='JUNE';
                       IF PeriodMonth1 = 6 THEN
                       PeriodToDesc:='JUNE';
                
                       IF PeriodMonth = 7 THEN
                       PeriodFromDesc:='JULY';
                       IF PeriodMonth1 = 7 THEN
                       PeriodToDesc:='JULY';
                
                       IF PeriodMonth = 8 THEN
                       PeriodFromDesc:='AUGUST';
                       IF PeriodMonth1 = 8 THEN
                       PeriodToDesc:='AUGUST';
                
                       IF PeriodMonth = 9 THEN
                       PeriodFromDesc:='SEPTEMBER';
                       IF PeriodMonth1 = 9 THEN
                       PeriodToDesc:='SEPTEMBER';
                
                       IF PeriodMonth = 10 THEN
                       PeriodFromDesc:='OCTOBER';
                       IF PeriodMonth1 = 10 THEN
                       PeriodToDesc:='OCTOBER';
                
                       IF PeriodMonth = 11 THEN
                       PeriodFromDesc:='NOVEMBER';
                       IF PeriodMonth1 = 11 THEN
                       PeriodToDesc:='NOVEMBER';
                
                       IF PeriodMonth = 12 THEN
                       PeriodFromDesc:='DECEMBER';
                       IF PeriodMonth1 = 12 THEN
                       PeriodToDesc:='DECEMBER';
                
                
                "Start Period":=PeriodFromDesc;
                "End Period":=PeriodToDesc;
                "Start Year":=FORMAT(PeriodYear);
                "End Year":=FORMAT(PeriodYear1);
                MODIFY;
                
                       //GAcadYearDesc:=FORMAT(PeriodFromDesc+' - '+FORMAT(PeriodYear)+' - '+PeriodToDesc+' - '+FORMAT(PeriodYear1));
                
                END;

            end;
        }
    }

    keys
    {
        key(Key1;"Student No","Unit Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        GIntakeDesc: Text;
        GAcadYearDesc: Text;
        PeriodMonth: Integer;
        PeriodYear: Integer;
        PeriodMonth1: Integer;
        PeriodYear1: Integer;
        PeriodFromDesc: Text;
        PeriodToDesc: Text;
        GAcadYear: Record "Academic Year";
}

