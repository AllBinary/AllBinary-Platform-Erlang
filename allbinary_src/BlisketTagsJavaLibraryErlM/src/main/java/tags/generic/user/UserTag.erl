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
% package tags.generic.user
% import javax.servlet.jsp.JspTagException
% import org.allbinary.business.user.role.UserRoleData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2

-module('UserTag').
-allbinary_package('tags.generic.user').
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'StoreValidationTransformTag':'$init'(This),
    init_fields(This),
        ok.

setRole(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, role}, Value),
        (fun(Target_N65816) -> (erlang:get({Target_N65816, '$class'})):put(Target_N65816, erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')), erlang:get({This, role})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setRole(This, Argument1) ->
    'StoreValidationTransformTag':setRole(This, Argument1).

% throws JspTagException
doStartTag(This) ->
        try
        try
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((fun(Target_N65953) -> (erlang:get({Target_N65953, '$class'})):compareTo(Target_N65953, (erlang:get(allbinary_java:static_key('GLOBALS2', 'EDIT')) + erlang:get(allbinary_java:static_key('GLOBALS2', 'EDIT')))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Edit Session Validation User View - i.e. User Profile Edit"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.EditValidationView");
                    false -> ok
                end,
                case ((fun(Target_N66076) -> (erlang:get({Target_N66076, '$class'})):compareTo(Target_N66076, erlang:get(allbinary_java:static_key('GLOBALS2', 'NEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "New User View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.NewUserView");
                    false ->
                    case ((fun(Target_N66126) -> (erlang:get({Target_N66126, '$class'})):compareTo(Target_N66126, erlang:get({erlang:get({This, commonStrings}), 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Add Validation User View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.AddValidationUserView");
                    false ->
                    case ((fun(Target_N66179) -> (erlang:get({Target_N66179, '$class'})):compareTo(Target_N66179, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Validation User View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.ViewValidationUserView");
                    false ->
                    case ((fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):compareTo(Target_N66229, erlang:get(allbinary_java:static_key('GLOBALS2', 'EDIT'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Validation User View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.EditValidationUserView");
                    false ->
                    case ((fun(Target_N66279) -> (erlang:get({Target_N66279, '$class'})):compareTo(Target_N66279, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Update Validation User View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.UpdateValidationUserView");
                    false ->
                    case ((fun(Target_N66332) -> (erlang:get({Target_N66332, '$class'})):compareTo(Target_N66332, erlang:get({erlang:get({This, commonStrings}), 'DELETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setName(This, "Delete Validation User View"),
                    (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.DeleteValidationUserView");
                    false ->
                    case ((fun(Target_N66385) -> (erlang:get({Target_N66385, '$class'})):compareTo(Target_N66385, erlang:get(allbinary_java:static_key('GLOBALS2', 'BACKUP'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):compareTo(Target_N66435, erlang:get(allbinary_java:static_key('GLOBALS2', 'RESTORE'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):compareTo(Target_N66485, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:error({'Exception', "View not implemented"});
                    false ->
                    case ((fun(Target_N66538) -> (erlang:get({Target_N66538, '$class'})):compareTo(Target_N66538, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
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

