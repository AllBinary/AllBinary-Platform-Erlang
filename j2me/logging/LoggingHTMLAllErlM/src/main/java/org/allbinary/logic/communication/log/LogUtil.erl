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
% package org.allbinary.logic.communication.log
% import org.allbinary.string.CommonStrings
% import playn.core.PlayN

-module('LogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'LOG_SUCCESS'}, "org.allbinary: "),
    erlang:put({This, logFormatUtil}, 'LogFormatUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('LogUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

putL(This, Log) ->
        SpecialMessage = (erlang:get({Log, '$class'})):getSpecialMessage(Log),
        AnyType = (erlang:get({Log, '$class'})):getObject(Log),
        FunctionName = (erlang:get({Log, '$class'})):getFunctionName(Log),
        Exception = (erlang:get({Log, '$class'})):getThrowable(Log),
        (erlang:get({This, '$class'})):put(This, SpecialMessage, AnyType, FunctionName, Exception).

putF(This, SpecialMessage, AnyType, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66161', className}, 'PreLogUtil':getClassName(AnyType)),
        case (erlang:get({local, ?MODULE, 'N66161', className}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66161', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'}));
            false -> ok
        end,
        Message = (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):getS(Target_N66309, erlang:get({local, ?MODULE, 'N66161', className}), FunctionName, SpecialMessage) end)(erlang:get({This, logFormatUtil})),
        (fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):debug(Target_N66378, allbinary_java:string_concat([erlang:get({This, 'LOG_SUCCESS'}), Message])) end)('PlayN':log()).

putFS(This, SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        Message = (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):getS(Target_N66552, ClassName, FunctionName, SpecialMessage) end)(erlang:get({This, logFormatUtil})),
        (fun(Target_N66621) -> (erlang:get({Target_N66621, '$class'})):debug(Target_N66621, allbinary_java:string_concat([erlang:get({This, 'LOG_SUCCESS'}), Message])) end)('PlayN':log()).

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66769', className}, 'PreLogUtil':getClassName(AnyType)),
        case (erlang:get({local, ?MODULE, 'N66769', className}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66769', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'}));
            false -> ok
        end,
        Message = (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):get(Target_N66917, erlang:get({local, ?MODULE, 'N66769', className}), FunctionName, SpecialMessage, Exception) end)(erlang:get({This, logFormatUtil})),
        case (Exception =/= undefined) of
            true ->
            (fun(Target_N67080) -> (erlang:get({Target_N67080, '$class'})):error(Target_N67080, allbinary_java:string_concat([erlang:get({This, 'LOG_SUCCESS'}), Message]), Exception) end)('PlayN':log());
            false ->
            (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):debug(Target_N67018, allbinary_java:string_concat([erlang:get({This, 'LOG_SUCCESS'}), Message])) end)('PlayN':log())
        end.

