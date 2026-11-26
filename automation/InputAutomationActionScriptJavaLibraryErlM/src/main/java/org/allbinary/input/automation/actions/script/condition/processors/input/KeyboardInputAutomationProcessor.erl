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
% package org.allbinary.input.automation.actions.script.condition.processors.input
% import org.allbinary.input.automation.robot.InputRobotInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('KeyboardInputAutomationProcessor').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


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
process(KeyActionScriptInputInterface) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START'}), (erlang:get({KeyActionScriptInputInterface, '$class'})):toString(KeyActionScriptInputInterface)]), "KeyInputAutomationProcessor", erlang:get({CommonStrings, 'PROCESS'})),
        InputRobotInterface = (erlang:get({KeyActionScriptInputInterface, '$class'})):getInputRobotInterface(KeyActionScriptInputInterface),
        Integer = (erlang:get({KeyActionScriptInputInterface, '$class'})):getKeyArray(KeyActionScriptInputInterface),
        case ((erlang:get({KeyActionScriptInputInterface, '$class'})):getDelayBetweenKeys(KeyActionScriptInputInterface) =:= 0) of
            true ->
            lists:foreach(fun(Index) ->
                case (erlang:get({KeyActionScriptInputInterface, '$class'})):isPress(KeyActionScriptInputInterface) of
                    true ->
                    (erlang:get({InputRobotInterface, '$class'})):keyPress(InputRobotInterface, array:get(Index, Integer));
                    false -> ok
                end
            end, lists:seq(0, array:size((erlang:get({KeyActionScriptInputInterface, '$class'})):getKeyArray(KeyActionScriptInputInterface)) - 1)),
            timer:sleep((erlang:get({KeyActionScriptInputInterface, '$class'})):getTime(KeyActionScriptInputInterface)),
            lists:foreach(fun(Index) ->
                case (erlang:get({KeyActionScriptInputInterface, '$class'})):isRelease(KeyActionScriptInputInterface) of
                    true ->
                    (erlang:get({InputRobotInterface, '$class'})):keyRelease(InputRobotInterface, array:get(Index, Integer));
                    false -> ok
                end
            end, lists:seq((array:size((erlang:get({KeyActionScriptInputInterface, '$class'})):getKeyArray(KeyActionScriptInputInterface)) - 1), 0, -1));
            false ->
            lists:foreach(fun(Index) ->
                case (erlang:get({KeyActionScriptInputInterface, '$class'})):isPress(KeyActionScriptInputInterface) of
                    true ->
                    (erlang:get({InputRobotInterface, '$class'})):keyPress(InputRobotInterface, array:get(Index, Integer));
                    false -> ok
                end,
                timer:sleep((erlang:get({KeyActionScriptInputInterface, '$class'})):getTime(KeyActionScriptInputInterface)),
                case (erlang:get({KeyActionScriptInputInterface, '$class'})):isRelease(KeyActionScriptInputInterface) of
                    true ->
                    (erlang:get({InputRobotInterface, '$class'})):keyRelease(InputRobotInterface, array:get(Index, Integer));
                    false -> ok
                end,
                TimeHelper = 'TimeDelayHelper':new((erlang:get({KeyActionScriptInputInterface, '$class'})):getDelayBetweenKeys(KeyActionScriptInputInterface)),
                erlang:put({local, ?MODULE, 'N65775', toLong}, 0),
                (fun Loop() -> case ((not (erlang:get({TimeHelper, '$class'})):isTimeTNT(TimeHelper)) orelse (erlang:get({local, ?MODULE, 'N65775', toLong}) > 6000)) of true ->
                    erlang:put({local, ?MODULE, 'N65775', toLong}, erlang:get({local, ?MODULE, 'N65775', toLong}) + 1),
                    timer:sleep(50),
                    Loop();
                false -> ok end end)()
            end, lists:seq(0, array:size((erlang:get({KeyActionScriptInputInterface, '$class'})):getKeyArray(KeyActionScriptInputInterface)) - 1))
        end.

