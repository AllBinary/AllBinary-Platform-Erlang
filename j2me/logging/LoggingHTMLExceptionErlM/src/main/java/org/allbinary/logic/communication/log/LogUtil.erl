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
    put({?MODULE, instance}, 'LogUtil':new()),
    ok.

init_fields(This) ->
    put({This, logFormatUtil}, 'LogFormatUtil':getInstance()),
    put({This, 'LOG_SUCCESS'}, "org.allbinary: "),
    ok.


getInstance() ->
        get(allbinary_java:static_key('LogUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

putL(This, Log) ->
        try
        case (Log =:= undefined) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        SpecialMessage = (get({Log, '$class'})):getSpecialMessage(Log),
        AnyType = (get({Log, '$class'})):getObject(Log),
        FunctionName = (get({Log, '$class'})):getFunctionName(Log),
        Exception = (get({Log, '$class'})):getThrowable(Log),
        (get({This, '$class'})):put(This, SpecialMessage, AnyType, FunctionName, Exception)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

putF(This, SpecialMessage, AnyType, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        put({local, className}, 'PreLogUtil':getClassName(AnyType)),
        case (get({local, className}) =:= undefined) of
            true ->
            put({local, className}, get({'CommonStrings':getInstance(), 'EMPTY'}));
            false -> ok
        end,
        Message = (get({get({This, logFormatUtil}), '$class'})):getS(get({This, logFormatUtil}), get({local, className}), FunctionName, SpecialMessage),
        (fun(Target_N66412) -> (get({Target_N66412, '$class'})):debug(Target_N66412, allbinary_java:string_concat([get({This, 'LOG_SUCCESS'}), Message])) end)('PlayN':log()).

putFS(This, SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        Message = (get({get({This, logFormatUtil}), '$class'})):getS(get({This, logFormatUtil}), ClassName, FunctionName, SpecialMessage),
        (fun(Target_N66655) -> (get({Target_N66655, '$class'})):debug(Target_N66655, allbinary_java:string_concat([get({This, 'LOG_SUCCESS'}), Message])) end)('PlayN':log()).

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        put({local, className}, 'PreLogUtil':getClassName(AnyType)),
        case (get({local, className}) =:= undefined) of
            true ->
            put({local, className}, get({'CommonStrings':getInstance(), 'EMPTY'}));
            false -> ok
        end,
        Message = (get({get({This, logFormatUtil}), '$class'})):get(get({This, logFormatUtil}), get({local, className}), FunctionName, SpecialMessage, Exception),
        case (Exception =/= undefined) of
            true ->
            (fun(Target_N67122) -> (get({Target_N67122, '$class'})):error(Target_N67122, allbinary_java:string_concat([get({This, 'LOG_SUCCESS'}), Message]), Exception) end)('PlayN':log());
            false ->
            (fun(Target_N67056) -> (get({Target_N67056, '$class'})):debug(Target_N67056, allbinary_java:string_concat([get({This, 'LOG_SUCCESS'}), Message])) end)('PlayN':log())
        end.

