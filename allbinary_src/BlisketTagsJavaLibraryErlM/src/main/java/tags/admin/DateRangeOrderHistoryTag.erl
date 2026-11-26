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
% import org.allbinary.logic.communication.log.LogUtil
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DateRangeOrderHistoryTag').
-allbinary_package('tags.admin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreValidationTransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreValidationTransformTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, status, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'StoreValidationTransformTag':'$init'(This),
        init_fields(This).

setStatus(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, status}, Value);
setStatus(This, Argument1) ->
    'StoreValidationTransformTag':setStatus(This, Argument1).

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N66024) -> (erlang:get({Target_N66024, '$class'})):contains(Target_N66024, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66083) -> (erlang:get({Target_N66083, '$class'})):putF(Target_N66083, "Tag Start", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setName(This, "Range Order History View"),
            (erlang:get({This, '$class'})):setObjectFile(This, "views.admin.orderhistory.DateRangeOrderHistoryView"),
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                case ((fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):compareTo(Target_N66210, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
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

