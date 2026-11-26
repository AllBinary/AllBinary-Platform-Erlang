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
% package views
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ValidationOnlyTempUtil').
-allbinary_package('views').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ValidationOnlyTempUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ValidationOnlyTempUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
view(This, ValidationComponentInterface) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            case (fun(Target_N66028) -> (erlang:get({Target_N66028, '$class'})):contains(Target_N66028, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66087) -> (erlang:get({Target_N66087, '$class'})):putF(Target_N66087, allbinary_java:string_concat(["View Name: ", (fun(Target_N66115) -> (erlang:get({Target_N66115, '$class'})):getName(Target_N66115) end)((erlang:get({ValidationComponentInterface, '$class'})):getTransformInfoInterface(ValidationComponentInterface))]), This, "view()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66200) -> (erlang:get({Target_N66200, '$class'})):contains(Target_N66200, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):put(Target_N66259, erlang:get({CommonStrings, 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

