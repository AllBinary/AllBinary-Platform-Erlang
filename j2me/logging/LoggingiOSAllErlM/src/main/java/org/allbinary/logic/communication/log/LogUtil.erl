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
% import org.allbinary.logic.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('LogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogUtil':new()),
    erlang:put({?MODULE, 'LOG_SUCCESS'}, "org.allbinary: "),
    ok.

init_fields(This) ->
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
        erlang:put({local, ?MODULE, 'N66176', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
        case ('Class':getName(erlang:get({AnyType, '$class'})) =/= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66176', className}, allbinary_java:to_string((fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):toString(Target_N66303) end)((fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):append(Target_N66310, integer_to_list((fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):hashCode(Target_N66418, AnyType) end)('TsUtil':getInstance()), 16)) end)((fun(Target_N66317) -> (erlang:get({Target_N66317, '$class'})):append(Target_N66317, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):append(Target_N66324, 'Class':getName(erlang:get({AnyType, '$class'}))) end)('StringMaker':new()))))));
            false -> ok
        end,
        Message = (fun(Target_N66483) -> (erlang:get({Target_N66483, '$class'})):getS(Target_N66483, erlang:get({local, ?MODULE, 'N66176', className}), FunctionName, SpecialMessage) end)(erlang:get({This, logFormatUtil})),
        io:format("~ts", [allbinary_java:to_string(erlang:get(allbinary_java:static_key('LogUtil', 'LOG_SUCCESS')))]),
        io:format("~ts~n", [allbinary_java:to_string(Message)]).

putFS(This, SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66727', className}, ClassName),
        erlang:put({local, ?MODULE, 'N66727', className}, allbinary_java:to_string((fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):toString(Target_N66763) end)((fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):append(Target_N66770, integer_to_list((fun(Target_N66862) -> (erlang:get({Target_N66862, '$class'})):hashCode(Target_N66862, erlang:get({This, anyType})) end)('TsUtil':getInstance()), 16)) end)((fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):append(Target_N66777, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):append(Target_N66784, erlang:get({local, ?MODULE, 'N66727', className})) end)('StringMaker':new())))))),
        Message = (fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):getS(Target_N66924, erlang:get({local, ?MODULE, 'N66727', className}), FunctionName, SpecialMessage) end)(erlang:get({This, logFormatUtil})),
        io:format("~ts", [allbinary_java:to_string(erlang:get(allbinary_java:static_key('LogUtil', 'LOG_SUCCESS')))]),
        io:format("~ts~n", [allbinary_java:to_string(Message)]).

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67203', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
        case ('Class':getName(erlang:get({AnyType, '$class'})) =/= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N67203', className}, allbinary_java:to_string((fun(Target_N67330) -> (erlang:get({Target_N67330, '$class'})):toString(Target_N67330) end)((fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):append(Target_N67337, integer_to_list((fun(Target_N67445) -> (erlang:get({Target_N67445, '$class'})):hashCode(Target_N67445, AnyType) end)('TsUtil':getInstance()), 16)) end)((fun(Target_N67344) -> (erlang:get({Target_N67344, '$class'})):append(Target_N67344, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N67351) -> (erlang:get({Target_N67351, '$class'})):append(Target_N67351, 'Class':getName(erlang:get({AnyType, '$class'}))) end)('StringMaker':new()))))));
            false -> ok
        end,
        Message = (fun(Target_N67510) -> (erlang:get({Target_N67510, '$class'})):get(Target_N67510, erlang:get({local, ?MODULE, 'N67203', className}), FunctionName, SpecialMessage, Exception) end)(erlang:get({This, logFormatUtil})),
        io:format("~ts", [allbinary_java:to_string(erlang:get(allbinary_java:static_key('LogUtil', 'LOG_SUCCESS')))]),
        io:format("~ts~n", [allbinary_java:to_string(Message)]).

