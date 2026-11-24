%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package tags.admin
% import javax.servlet.jsp.JspTagException
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2

-module('WorkFlowsTag').
-allbinary_package('tags.admin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreValidationTransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreValidationTransformTag', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'StoreValidationTransformTag':'$init'(This),
    init_fields(This),
        ok.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case ((get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((fun(Target_N65757) -> (get({Target_N65757, '$class'})):compareTo(Target_N65757, get(allbinary_java:static_key('GLOBALS2', 'NEW'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "New WorkFlow View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.workflow.NewView");
                    false ->
                    case ((fun(Target_N65807) -> (get({Target_N65807, '$class'})):compareTo(Target_N65807, get({get({This, commonStrings}), 'INSERT'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Add Validation WorkFlow View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.workflow.AddValidationView");
                    false ->
                    case ((fun(Target_N65860) -> (get({Target_N65860, '$class'})):compareTo(Target_N65860, get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Validation WorkFlow View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.workflow.WorkflowsValidationView");
                    false ->
                    case ((fun(Target_N65910) -> (get({Target_N65910, '$class'})):compareTo(Target_N65910, get(allbinary_java:static_key('GLOBALS2', 'EDIT'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Validation WorkFlow View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.workflow.EditValidationView");
                    false ->
                    case ((fun(Target_N65960) -> (get({Target_N65960, '$class'})):compareTo(Target_N65960, get({get({This, commonStrings}), 'UPDATE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Update Validation WorkFlow View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.workflow.UpdateValidationView");
                    false ->
                    case ((fun(Target_N66013) -> (get({Target_N66013, '$class'})):compareTo(Target_N66013, get({get({This, commonStrings}), 'DELETE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Delete Validation WorkFlow View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.workflow.DeleteValidationView");
                    false ->
                    case ((fun(Target_N66066) -> (get({Target_N66066, '$class'})):compareTo(Target_N66066, get(allbinary_java:static_key('GLOBALS2', 'BACKUP'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66116) -> (get({Target_N66116, '$class'})):compareTo(Target_N66116, get(allbinary_java:static_key('GLOBALS2', 'RESTORE'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66166) -> (get({Target_N66166, '$class'})):compareTo(Target_N66166, get({get({This, commonStrings}), 'DROP'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66219) -> (get({Target_N66219, '$class'})):compareTo(Target_N66219, get({get({This, commonStrings}), 'CREATE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["No Such View Command: ", (get({This, '$class'})):getCommand(This)])})
                end
                end
                end
                end
                end
                end
                end
                end
                end
                end,
                throw({'$return', 'StoreValidationTransformTag':doStartTag(This)});
                false -> ok
            end,
            erlang:error({'Exception', "Command Null"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('StoreValidationTransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

