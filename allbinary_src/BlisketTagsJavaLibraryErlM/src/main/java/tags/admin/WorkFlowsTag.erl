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
    erlang:put({This, '$class'}, ?MODULE),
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
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((fun(Target_N65757) -> (erlang:get({Target_N65757, '$class'})):compareTo(Target_N65757, erlang:get(allbinary_java:static_key('GLOBALS2', 'NEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "New WorkFlow View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.admin.workflow.NewView");
                    false ->
                    case ((fun(Target_N65807) -> (erlang:get({Target_N65807, '$class'})):compareTo(Target_N65807, erlang:get({erlang:get({This, commonStrings}), 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Add Validation WorkFlow View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.admin.workflow.AddValidationView");
                    false ->
                    case ((fun(Target_N65860) -> (erlang:get({Target_N65860, '$class'})):compareTo(Target_N65860, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Validation WorkFlow View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.admin.workflow.WorkflowsValidationView");
                    false ->
                    case ((fun(Target_N65910) -> (erlang:get({Target_N65910, '$class'})):compareTo(Target_N65910, erlang:get(allbinary_java:static_key('GLOBALS2', 'EDIT'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Validation WorkFlow View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.admin.workflow.EditValidationView");
                    false ->
                    case ((fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):compareTo(Target_N65960, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Update Validation WorkFlow View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.admin.workflow.UpdateValidationView");
                    false ->
                    case ((fun(Target_N66013) -> (erlang:get({Target_N66013, '$class'})):compareTo(Target_N66013, erlang:get({erlang:get({This, commonStrings}), 'DELETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Delete Validation WorkFlow View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.admin.workflow.DeleteValidationView");
                    false ->
                    case ((fun(Target_N66066) -> (erlang:get({Target_N66066, '$class'})):compareTo(Target_N66066, erlang:get(allbinary_java:static_key('GLOBALS2', 'BACKUP'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):compareTo(Target_N66116, erlang:get(allbinary_java:static_key('GLOBALS2', 'RESTORE'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66166) -> (erlang:get({Target_N66166, '$class'})):compareTo(Target_N66166, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):compareTo(Target_N66219, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["No Such View Command: ", (erlang:get({This, '$class'})):getCommand(This)])})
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
            'AbResponseHandler':sendJspTagRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('StoreValidationTransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

