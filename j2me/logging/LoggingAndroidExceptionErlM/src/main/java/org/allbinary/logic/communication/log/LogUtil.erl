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

-module('LogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logFormatUtil}, 'LogFormatUtil':getInstance()),
    erlang:put({This, 'LABEL'}, "org.allbinary"),
    erlang:put({This, 'LOG_SUCCESS'}, "org.allbinary: "),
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
        case (Log =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):put(This, SpecialMessage, AnyType, FunctionName, Exception);
            false -> ok
        end.

putF(This, SpecialMessage, AnyType, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        ok.

putFS(This, SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        ok.

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66378', className}, erlang:get({This, 'LABEL'})),
        erlang:put({local, ?MODULE, 'N66378', className}, atom_to_list(erlang:get({AnyType, '$class'}))),
        Message = (fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):get(Target_N66487, erlang:get({local, ?MODULE, 'N66378', className}), FunctionName, SpecialMessage, Exception) end)(erlang:get({This, logFormatUtil})),
        (fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):i(Target_N66560, erlang:get({This, 'LABEL'}), allbinary_java:string_concat([erlang:get({This, 'LOG_SUCCESS'}), Message])) end)(erlang:get({erlang:get(allbinary_java:static_key('android', util)), 'Log'})).

