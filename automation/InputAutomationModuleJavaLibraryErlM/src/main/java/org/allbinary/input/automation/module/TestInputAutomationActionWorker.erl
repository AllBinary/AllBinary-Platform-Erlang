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
% package org.allbinary.input.automation.module
% import java.util.Set
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.InputRobotInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface
% import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface
% import org.allbinary.util.ABHashtable

-module('TestInputAutomationActionWorker').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbstractInputAutomationWorker']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbstractInputAutomationWorker', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, sleep, 0),
    ok.


new(Sleep, InputAutomationActionInterface, ImageComparatorConstraintsInterface, MotionRectangleConstraintsInterface) when is_integer(Sleep) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Sleep, InputAutomationActionInterface, ImageComparatorConstraintsInterface, MotionRectangleConstraintsInterface),
    This.

'$init'(This, Sleep, InputAutomationActionInterface, ImageComparatorConstraintsInterface, MotionRectangleConstraintsInterface) when is_integer(Sleep) ->
        'AbstractInputAutomationWorker':'$init'(This, InputAutomationActionInterface),
        init_fields(This),
        (fun(Target_N65927) -> (erlang:get({Target_N65927, '$class'})):putF(Target_N65927, "BasicTestAttackWorder", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, sleep}, Sleep).

% throws Exception
processBetweenWorkers(This) ->
        timer:sleep(2000).

% throws Exception
process(This) ->
        (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):putF(Target_N66170, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        Hashtable = (fun(Target_N66252) -> (erlang:get({Target_N66252, '$class'})):get(Target_N66252) end)('InputRobotFactory':getInstance()),
        Set = (erlang:get({Hashtable, '$class'})):keySet(Hashtable),
        InputTypeNameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(InputTypeNameArray),
        lists:foreach(fun(Index) ->
            InputTypeNameString = array:get(Index, InputTypeNameArray),
            Robot = (erlang:get({Hashtable, '$class'})):get(Hashtable, InputTypeNameString),
            case (erlang:get({This, sleep}) > 0) of
                true ->
                timer:sleep(erlang:get({This, sleep}));
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

