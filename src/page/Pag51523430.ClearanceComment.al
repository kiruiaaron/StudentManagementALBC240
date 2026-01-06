
page 51523430 "Clearance Comment"
{

    layout
    {
        area(content)
        {
            field(RejectComments;RejectComments)
            {
                Caption = 'Comment';
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF RejectComments='' THEN
          ERROR('Comment cannot be empty');
    end;

    var
        RejectComments: Text;

    procedure GetRejectComments() Comment: Text
    begin
        Comment:=RejectComments;
    end;
}

