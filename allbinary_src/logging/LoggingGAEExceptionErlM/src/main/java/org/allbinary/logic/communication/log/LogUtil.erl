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
% import java.util.logging.Level
% import org.allbinary.logic.string.StringMaker
% import java.util.logging.Logger
% import org.allbinary.string.CommonStrings

-module('LogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logger}, 'Logger':getLogger((erlang:get({'LogUtil', '$class'})):getName('LogUtil'))),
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

init(This) ->
        'PreLogUtil':put("Loggin Initialized", This, "init()").

putL(This, Log) ->
        Exception = (erlang:get({Log, '$class'})):getThrowable(Log),
        try
            case (Exception =/= undefined) of
                true ->
                SpecialMessage = (erlang:get({Log, '$class'})):getSpecialMessage(Log),
                AnyType = (erlang:get({Log, '$class'})):getObject(Log),
                FunctionName = (erlang:get({Log, '$class'})):getFunctionName(Log),
                erlang:put({local, ?MODULE, 'N66021', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
                Clazz = erlang:get({AnyType, '$class'}),
                case ('Class':getName(Clazz) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66021', className}, 'Class':getName(Clazz));
                    false -> ok
                end,
                Message = (fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):get(Target_N66406, erlang:get({local, ?MODULE, 'N66021', className}), FunctionName, SpecialMessage, Exception) end)(erlang:get({This, logFormatUtil})),
                (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):log(Target_N66479, erlang:get(allbinary_java:static_key('Level', 'INFO')), Message) end)(erlang:get({This, logger}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        try
            erlang:put({local, ?MODULE, 'N66611', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
            Clazz = erlang:get({AnyType, '$class'}),
            case ('Class':getName(Clazz) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66611', className}, 'Class':getName(Clazz));
                false -> ok
            end,
            Message = (fun(Target_N66800) -> (erlang:get({Target_N66800, '$class'})):getS(Target_N66800, erlang:get({local, ?MODULE, 'N66611', className}), FunctionName, SpecialMessage) end)(erlang:get({This, logFormatUtil})),
            case (Exception =/= undefined) of
                true ->
                (fun(Target_N66950) -> (erlang:get({Target_N66950, '$class'})):log(Target_N66950, erlang:get(allbinary_java:static_key('Level', 'SEVERE')), Message, Exception) end)(erlang:get({This, logger}));
                false ->
                (fun(Target_N66889) -> (erlang:get({Target_N66889, '$class'})):log(Target_N66889, erlang:get(allbinary_java:static_key('Level', 'INFO')), Message) end)(erlang:get({This, logger}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

