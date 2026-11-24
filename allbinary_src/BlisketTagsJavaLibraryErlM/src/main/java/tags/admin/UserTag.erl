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
% import org.allbinary.business.user.role.UserRoleData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.sql.SqlStrings
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2

-module('UserTag').
-allbinary_package('tags.admin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreValidationTransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreValidationTransformTag', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, role, undefined),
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

setRole(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, role}, Value),
        (fun(Target_N65846) -> (get({Target_N65846, '$class'})):put(Target_N65846, get(allbinary_java:static_key('UserRoleData', 'NAME')), get({This, role})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setRole(This, Argument1) ->
    'StoreValidationTransformTag':setRole(This, Argument1).

% throws JspTagException
doStartTag(This) ->
        try
        try
            case ((get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((fun(Target_N65983) -> (get({Target_N65983, '$class'})):compareTo(Target_N65983, get(allbinary_java:static_key('GLOBALS2', 'NEW'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "New User View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.user.NewUserView");
                    false ->
                    case (((fun(Target_N66037) -> (get({Target_N66037, '$class'})):compareTo(Target_N66037, get({get({This, commonStrings}), 'INSERT'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N66087) -> (get({Target_N66087, '$class'})):compareTo(Target_N66087, get({'SqlStrings':getInstance(), 'INSERT_INTO'})) end)((get({This, '$class'})):getCommand(This)) =:= 0)) of
                    true ->
                    (get({This, '$class'})):setName(This, "Add Validation User View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.user.AddValidationUserView");
                    false ->
                    case ((fun(Target_N66146) -> (get({Target_N66146, '$class'})):compareTo(Target_N66146, get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Validation User View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.user.ViewValidationUserView");
                    false ->
                    case ((fun(Target_N66196) -> (get({Target_N66196, '$class'})):compareTo(Target_N66196, get(allbinary_java:static_key('GLOBALS2', 'EDIT'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Validation User View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.user.EditValidationUserView");
                    false ->
                    case (((fun(Target_N66250) -> (get({Target_N66250, '$class'})):compareTo(Target_N66250, get({get({This, commonStrings}), 'UPDATE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N66300) -> (get({Target_N66300, '$class'})):compareTo(Target_N66300, get({'SqlStrings':getInstance(), 'UPDATE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0)) of
                    true ->
                    (get({This, '$class'})):setName(This, "Update Validation User View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.user.UpdateValidationUserView");
                    false ->
                    case ((fun(Target_N66359) -> (get({Target_N66359, '$class'})):compareTo(Target_N66359, get({get({This, commonStrings}), 'DELETE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (get({This, '$class'})):setName(This, "Delete Validation User View"),
                    (get({This, '$class'})):setObjectFile(This, "views.admin.user.DeleteValidationUserView");
                    false ->
                    case ((fun(Target_N66412) -> (get({Target_N66412, '$class'})):compareTo(Target_N66412, get(allbinary_java:static_key('GLOBALS2', 'BACKUP'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66462) -> (get({Target_N66462, '$class'})):compareTo(Target_N66462, get(allbinary_java:static_key('GLOBALS2', 'RESTORE'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66512) -> (get({Target_N66512, '$class'})):compareTo(Target_N66512, get({get({This, commonStrings}), 'DROP'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66565) -> (get({Target_N66565, '$class'})):compareTo(Target_N66565, get({get({This, commonStrings}), 'CREATE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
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

