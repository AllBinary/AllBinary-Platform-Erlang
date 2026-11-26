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
% import org.allbinary.logic.communication.log.LogFormatUtil

-module('Log').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logFormatUtil}, 'LogFormatUtil':getInstance()),
    allbinary_java:init_field(This, specialMessage, undefined),
    allbinary_java:init_field(This, anyType, undefined),
    allbinary_java:init_field(This, functionName, undefined),
    allbinary_java:init_field(This, exception, undefined),
    ok.


new(SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SpecialMessage, AnyType, FunctionName, Exception),
    This.

'$init'(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
    init_fields(This),
        erlang:put({This, specialMessage}, SpecialMessage),
        erlang:put({This, anyType}, AnyType),
        erlang:put({This, functionName}, FunctionName),
        erlang:put({This, exception}, Exception).

getSpecialMessage(This) ->
        erlang:get({This, specialMessage}).

getObject(This) ->
        erlang:get({This, anyType}).

getFunctionName(This) ->
        erlang:get({This, functionName}).

getThrowable(This) ->
        erlang:get({This, exception}).

toString(This) ->
        erlang:put({local, ?MODULE, 'N66247', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
        Clazz = erlang:get({erlang:get({This, anyType}), '$class'}),
        case ('Class':getName(Clazz) =/= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66247', className}, 'Class':getName(Clazz));
            false -> ok
        end,
        (fun(Target_N66423) -> (erlang:get({Target_N66423, '$class'})):get(Target_N66423, erlang:get({local, ?MODULE, 'N66247', className}), erlang:get({This, functionName}), erlang:get({This, specialMessage}), erlang:get({This, exception})) end)(erlang:get({This, logFormatUtil})).

