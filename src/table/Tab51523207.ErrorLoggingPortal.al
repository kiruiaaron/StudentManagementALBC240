

table 51523207 "ErrorLogging_Portal"
{

    fields
    {
        field(1;ErrorLogID;Integer)
        {
            AutoIncrement = true;
        }
        field(2;DateOccured;DateTime)
        {
        }
        field(3;Section;Text[30])
        {
        }
        field(4;UserID;Text[30])
        {
        }
        field(5;RequestBody;BLOB)
        {
        }
        field(6;StackTrace;BLOB)
        {
        }
        field(7;PortalType;Option)
        {
            OptionCaption = ',Student,Staff,Lecturer';
            OptionMembers = ,Student,Staff,Lecturer;
        }
    }

    keys
    {
        key(Key1;ErrorLogID)
        {
        }
    }

    fieldgroups
    {
    }
}

