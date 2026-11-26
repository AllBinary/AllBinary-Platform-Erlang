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
% import org.allbinary.logic.NullUtil
% import org.allbinary.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('LogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, logFormatUtil}, 'LogFormatUtil':getInstance()),
    erlang:put({This, 'LABEL'}, "org.allbinary"),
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
        (erlang:get({This, '$class'})):put(This, SpecialMessage, AnyType, FunctionName, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})).

putFS(This, SpecialMessage, String, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(String) orelse String =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        (erlang:get({This, '$class'})):putS(This, SpecialMessage, String, FunctionName, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})).

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66592', className}, erlang:get({This, 'LABEL'})),
        erlang:put({local, ?MODULE, 'N66592', className}, allbinary_java:to_string((fun(Target_N66666) -> (erlang:get({Target_N66666, '$class'})):toString(Target_N66666) end)((fun(Target_N66673) -> (erlang:get({Target_N66673, '$class'})):append(Target_N66673, integer_to_list((fun(Target_N66776) -> (erlang:get({Target_N66776, '$class'})):hashCode(Target_N66776, AnyType) end)('TsUtil':getInstance()), 16)) end)((fun(Target_N66680) -> (erlang:get({Target_N66680, '$class'})):append(Target_N66680, erlang:get({erlang:get({This, commonSeps}), 'COLON'})) end)((fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):append(Target_N66687, atom_to_list(erlang:get({AnyType, '$class'}))) end)('StringMaker':new())))))),
        Message = (fun(Target_N66842) -> (erlang:get({Target_N66842, '$class'})):get(Target_N66842, erlang:get({local, ?MODULE, 'N66592', className}), FunctionName, SpecialMessage, Exception) end)(erlang:get({This, logFormatUtil})),
        (fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):i(Target_N66915, erlang:get({This, 'LABEL'}), Message) end)(erlang:get({erlang:get(allbinary_java:static_key('android', util)), 'Log'})).

putS(This, SpecialMessage, String, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(String) orelse String =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67076', className}, erlang:get({This, 'LABEL'})),
        erlang:put({local, ?MODULE, 'N67076', className}, allbinary_java:to_string((fun(Target_N67150) -> (erlang:get({Target_N67150, '$class'})):toString(Target_N67150) end)((fun(Target_N67157) -> (erlang:get({Target_N67157, '$class'})):append(Target_N67157, integer_to_list((fun(Target_N67244) -> (erlang:get({Target_N67244, '$class'})):hashCode(Target_N67244, String) end)('TsUtil':getInstance()), 16)) end)((fun(Target_N67164) -> (erlang:get({Target_N67164, '$class'})):append(Target_N67164, erlang:get({erlang:get({This, commonSeps}), 'COLON'})) end)((fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):append(Target_N67171, String) end)('StringMaker':new())))))),
        Message = (fun(Target_N67310) -> (erlang:get({Target_N67310, '$class'})):get(Target_N67310, erlang:get({local, ?MODULE, 'N67076', className}), FunctionName, SpecialMessage, Exception) end)(erlang:get({This, logFormatUtil})),
        (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):i(Target_N67383, erlang:get({This, 'LABEL'}), Message) end)(erlang:get({erlang:get(allbinary_java:static_key('android', util)), 'Log'})).

