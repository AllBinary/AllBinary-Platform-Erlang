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
% import org.allbinary.logic.java.exception.ExceptionUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.time.TimeStampUtil

-module('LogFormatUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogFormatUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, timeStampUtil}, 'TimeStampUtil':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, 'NONE'}, "None"),
    erlang:put({This, 'LOG_ERROR'}, "\nLog-Error: "),
    erlang:put({This, 'EMPTY'}, "Empty"),
    erlang:put({This, 'STACK_TRACE'}, "\nStack Trace: "),
    erlang:put({This, 'TIME'}, "Time: "),
    erlang:put({This, 'CLASS_NAME'}, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
    erlang:put({This, 'FUNCTION_CALL'}, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})),
    erlang:put({This, 'SPECIAL_MESSAGE'}, "> "),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, exceptionUtil}, 'ExceptionUtil':getInstance()),
    erlang:put({This, nullUtil}, 'NullUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('LogFormatUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

get(This, ClassName, FunctionName, SpecialMessage, Exception) when (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined), (is_list(SpecialMessage) orelse SpecialMessage =:= undefined) ->
        StringBuffer = (erlang:get({This, '$class'})):getF(This, ClassName, FunctionName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getO(This, Exception)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPECIAL_MESSAGE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SpecialMessage),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getS(This, ClassName, FunctionName, SpecialMessage) when (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined), (is_list(SpecialMessage) orelse SpecialMessage =:= undefined) ->
        StringBuffer = (erlang:get({This, '$class'})):getF(This, ClassName, FunctionName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPECIAL_MESSAGE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SpecialMessage),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getF(This, ClassName, FunctionName) when (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67033', functionName}, FunctionName),
        case (erlang:get({local, ?MODULE, 'N67033', functionName}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N67033', functionName}, erlang:get({This, 'NONE'}));
            false -> ok
        end,
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TIME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67200) -> (erlang:get({Target_N67200, '$class'})):getAsString(Target_N67200) end)(erlang:get({This, timeStampUtil}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'CLASS_NAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ClassName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'FUNCTION_CALL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67033', functionName})),
        StringBuffer.

getO(This, Exception) ->
        try
        case (Exception =/= erlang:get({erlang:get({This, nullUtil}), 'NULL_OBJECT'})) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LOG_ERROR'})),
            ExceptionAsString = (erlang:get({Exception, '$class'})):toString(Exception),
            case (ExceptionAsString =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ExceptionAsString);
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'EMPTY'}))
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'STACK_TRACE'})),
            case (Exception =/= erlang:get({erlang:get({This, nullUtil}), 'NULL_OBJECT'})) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68043) -> (erlang:get({Target_N68043, '$class'})):getStackTrace(Target_N68043, Exception) end)(erlang:get({This, exceptionUtil})));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, stringUtil}), 'NULL_STRING'}))
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false ->
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

