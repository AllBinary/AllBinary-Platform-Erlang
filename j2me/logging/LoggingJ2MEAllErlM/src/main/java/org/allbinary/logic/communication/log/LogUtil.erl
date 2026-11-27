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
% import org.allbinary.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('LogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logFormatUtil}, 'LogFormatUtil':getInstance()),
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
        (erlang:get({This, '$class'})):put(This, SpecialMessage, AnyType, FunctionName, Exception).

putF(This, SpecialMessage, AnyType, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66171', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
        case ('Class':getName(erlang:get({AnyType, '$class'})) =/= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66171', className}, allbinary_java:to_string((fun(Target_N66298) -> (erlang:get({Target_N66298, '$class'})):toString(Target_N66298) end)((fun(Target_N66305) -> (erlang:get({Target_N66305, '$class'})):append(Target_N66305, integer_to_list((fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):hashCode(Target_N66413, AnyType) end)('TsUtil':getInstance()), 16)) end)((fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):append(Target_N66312, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N66319) -> (erlang:get({Target_N66319, '$class'})):append(Target_N66319, 'Class':getName(erlang:get({AnyType, '$class'}))) end)('StringMaker':new()))))));
            false -> ok
        end,
        Message = (fun(Target_N66478) -> (erlang:get({Target_N66478, '$class'})):getS(Target_N66478, erlang:get({local, ?MODULE, 'N66171', className}), FunctionName, SpecialMessage) end)(erlang:get({This, logFormatUtil})),
        io:format("~ts", [allbinary_java:to_string(erlang:get({This, 'LOG_SUCCESS'}))]),
        io:format("~ts~n", [allbinary_java:to_string(Message)]).

putFS(This, SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        Message = (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):getS(Target_N66743, ClassName, FunctionName, SpecialMessage) end)(erlang:get({This, logFormatUtil})),
        io:format("~ts", [allbinary_java:to_string(erlang:get({This, 'LOG_SUCCESS'}))]),
        io:format("~ts~n", [allbinary_java:to_string(Message)]).

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67020', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
        case ('Class':getName(erlang:get({AnyType, '$class'})) =/= undefined) of
            true ->
            HashCodeValue = (fun(Target_N67137) -> (erlang:get({Target_N67137, '$class'})):hashCode(Target_N67137, AnyType) end)('TsUtil':getInstance()),
            HexString = integer_to_list(HashCodeValue, 16),
            erlang:put({local, ?MODULE, 'N67020', className}, allbinary_java:to_string((fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):toString(Target_N67273) end)((fun(Target_N67280) -> (erlang:get({Target_N67280, '$class'})):append(Target_N67280, HexString) end)((fun(Target_N67287) -> (erlang:get({Target_N67287, '$class'})):append(Target_N67287, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):append(Target_N67294, 'Class':getName(erlang:get({AnyType, '$class'}))) end)('StringMaker':new()))))));
            false -> ok
        end,
        Message = (fun(Target_N67407) -> (erlang:get({Target_N67407, '$class'})):get(Target_N67407, erlang:get({local, ?MODULE, 'N67020', className}), FunctionName, SpecialMessage, Exception) end)(erlang:get({This, logFormatUtil})),
        io:format("~ts", [allbinary_java:to_string(erlang:get({This, 'LOG_SUCCESS'}))]),
        io:format("~ts~n", [allbinary_java:to_string(Message)]).

