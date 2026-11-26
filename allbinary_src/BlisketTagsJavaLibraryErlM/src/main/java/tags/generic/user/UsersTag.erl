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

-module('UsersTag').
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
        erlang:put({This, role}, Value);
setRole(This, Argument1) ->
    'StoreValidationTransformTag':setRole(This, Argument1).

% throws JspTagException
doStartTag(This) ->
        try
        try
            (erlang:get({This, '$class'})):setName(This, "Generic Users View"),
            (erlang:get({This, '$class'})):setObjectFile(This, "views.generic.user.UsersValidationView"),
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                (fun(Target_N65940) -> (erlang:get({Target_N65940, '$class'})):put(Target_N65940, erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')), erlang:get({This, role})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                case ((fun(Target_N65997) -> (erlang:get({Target_N65997, '$class'})):compareTo(Target_N65997, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    ok;
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["No Such View Command: ", (erlang:get({This, '$class'})):getCommand(This)])})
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

