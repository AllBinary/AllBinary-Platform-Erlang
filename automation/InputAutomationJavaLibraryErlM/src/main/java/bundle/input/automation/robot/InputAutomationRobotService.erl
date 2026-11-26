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
% package bundle.input.automation.robot
% import org.allbinary.input.automation.robot.InputRobotInterface

-module('InputAutomationRobotService').
-allbinary_package('bundle.input.automation.robot').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InputAutomationRobotServiceInterface
-allbinary_implements(['InputAutomationRobotServiceInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, inputRobotInterfaceArray, undefined),
    ok.


new(InputRobotInterfaceArray) when (is_tuple(InputRobotInterfaceArray) orelse InputRobotInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputRobotInterfaceArray),
    This.

'$init'(This, InputRobotInterfaceArray) when (is_tuple(InputRobotInterfaceArray) orelse InputRobotInterfaceArray =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setInputRobotInterfaceArray(This, InputRobotInterfaceArray).

getInputRobotInterfaceArray(This) ->
        erlang:get({This, inputRobotInterfaceArray}).

setInputRobotInterfaceArray(This, InputRobotInterfaceArray) when (is_tuple(InputRobotInterfaceArray) orelse InputRobotInterfaceArray =:= undefined) ->
        erlang:put({This, inputRobotInterfaceArray}, InputRobotInterfaceArray).

