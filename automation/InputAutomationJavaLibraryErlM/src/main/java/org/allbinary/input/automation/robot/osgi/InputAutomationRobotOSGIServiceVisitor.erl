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
% package org.allbinary.input.automation.robot.osgi
% import bundle.input.automation.robot.InputAutomationRobotServiceInterface
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.InputRobotInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.osgi.OSGIServiceInterface
% import org.allbinary.osgi.OSGIServiceVisitorInterface
% import org.allbinary.string.CommonStrings

-module('InputAutomationRobotOSGIServiceVisitor').
-allbinary_package('org.allbinary.input.automation.robot.osgi').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OSGIServiceVisitorInterface
-allbinary_implements(['OSGIServiceVisitorInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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

visit(This, AnyType) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AnyType, 'OSGIServiceInterface')), visit__LOSGIServiceInterface_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65932} -> apply(?MODULE, AllBinaryOverload_N65932, [This, AnyType]);
        false -> visit__LAny_2(This, AnyType)
    end
% unreachable Java overload visit(OSGIServiceInterface osgiServiceInterface) has the same guards as an earlier clause
.

visit__LAny_2(This, AnyType) ->
        (erlang:get({This, '$class'})):visit(This, AnyType).

visit__LOSGIServiceInterface_2(This, OsgiServiceInterface) ->
        try
        try
            (fun(Target_N66046) -> (erlang:get({Target_N66046, '$class'})):putF(Target_N66046, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "visit") end)(erlang:get({This, logUtil})),
            InputAutomationRobotServiceInterface = OsgiServiceInterface,
            InputRobotInterfaceArray = (erlang:get({InputAutomationRobotServiceInterface, '$class'})):getInputRobotInterfaceArray(InputAutomationRobotServiceInterface),
            lists:foreach(fun(Index) ->
                (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):putF(Target_N66215, allbinary_java:string_concat(["Adding: ", (fun(Target_N66243) -> (erlang:get({Target_N66243, '$class'})):getName(Target_N66243) end)(array:get(Index, InputRobotInterfaceArray))]), This, "visit") end)(erlang:get({This, logUtil})),
                (fun(Target_N66285) -> (erlang:get({Target_N66285, '$class'})):add(Target_N66285, array:get(Index, InputRobotInterfaceArray)) end)('InputRobotFactory':getInstance())
            end, lists:seq(0, array:size(InputRobotInterfaceArray) - 1)),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):put(Target_N66442, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "visit", E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


