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
% package org.allbinary.media.image.comparison.motion
% import java.awt.Rectangle
% import java.awt.event.InputEvent
% import java.awt.event.KeyEvent
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.InputRobotInterface
% import org.allbinary.input.automation.robot.TempInputRobotNames
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable

-module('TestInputForMotionRectanglesResultsWorker').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MotionRectanglesResultsListener
-allbinary_implements(['MotionRectanglesResultsListener']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, index, 0),
    allbinary_java:init_field(This, running, false),
    allbinary_java:init_field(This, motionRectanglesVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, motionRectanglesVector}, 'BasicArrayListD':new()).

getMotionRectanglesVector(This) ->
        erlang:get({This, motionRectanglesVector}).

onMotionRectanglesImageComparisonResultsEvent(This, MotionRectanglesImageComparisonResultsEvent) ->
        (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):add(Target_N66302, (erlang:get({MotionRectanglesImageComparisonResultsEvent, '$class'})):getMotionRectangles(MotionRectanglesImageComparisonResultsEvent)) end)((erlang:get({This, '$class'})):getMotionRectanglesVector(This)),
        (erlang:get({This, '$class'})):run(This).

onEvent(This, AllBinaryEventObject) ->
        (erlang:get({This, '$class'})):onMotionRectanglesImageComparisonResultsEvent(This, AllBinaryEventObject).

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running).

run(This) ->
        try
            (fun(Target_N66613) -> (erlang:get({Target_N66613, '$class'})):putF(Target_N66613, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            MotionRectangles = (fun(Target_N66779) -> (erlang:get({Target_N66779, '$class'})):get(Target_N66779, 0) end)((erlang:get({This, '$class'})):getMotionRectanglesVector(This)),
            MotionRectangleVector = (erlang:get({MotionRectangles, '$class'})):getVector(MotionRectangles),
            case ((erlang:get({MotionRectangleVector, '$class'})):size(MotionRectangleVector) > 0) of
                true ->
                Rectangle = (erlang:get({MotionRectangleVector, '$class'})):get(MotionRectangleVector, 0),
                RobotHashtable = (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):get(Target_N66993) end)('InputRobotFactory':getInstance()),
                InputTypeNameArray = (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):toArray(Target_N67070) end)((erlang:get({RobotHashtable, '$class'})):keySet(RobotHashtable)),
                Size = array:size(InputTypeNameArray),
                lists:foreach(fun(Index) ->
                    InputTypeNameString = array:get(Index, InputTypeNameArray),
                    InputRobotInterface = (erlang:get({RobotHashtable, '$class'})):get(RobotHashtable, InputTypeNameString),
                    (erlang:get({InputRobotInterface, '$class'})):mouseMoveToTarget(InputRobotInterface, Rectangle),
                    case ((fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):compareTo(Target_N67332, erlang:get(allbinary_java:static_key('TempInputRobotNames', 'DX_NAME'))) end)((erlang:get({InputRobotInterface, '$class'})):getName(InputRobotInterface)) =:= 0) of
                        true ->
                        (erlang:get({InputRobotInterface, '$class'})):mousePress(InputRobotInterface, erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):mouseRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK'))),
                        (erlang:get({InputRobotInterface, '$class'})):mousePress(InputRobotInterface, erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):mouseRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK'))),
                        (erlang:get({InputRobotInterface, '$class'})):mousePress(InputRobotInterface, erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON3_MASK'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):mouseRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON3_MASK'))),
                        (erlang:get({InputRobotInterface, '$class'})):keyPress(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_1'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):keyRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_1'))),
                        (erlang:get({InputRobotInterface, '$class'})):keyPress(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_2'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):keyRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_2'))),
                        (erlang:get({InputRobotInterface, '$class'})):keyPress(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_3'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):keyRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_3'))),
                        (erlang:get({InputRobotInterface, '$class'})):keyPress(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_4'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):keyRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_4'))),
                        (erlang:get({InputRobotInterface, '$class'})):keyPress(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_F1'))),
                        timer:sleep(300),
                        (erlang:get({InputRobotInterface, '$class'})):keyRelease(InputRobotInterface, erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_F1')));
                        false -> ok
                    end
                end, lists:seq(0, Size - 1));
                false -> ok
            end,
            erlang:put({This, index}, erlang:get({This, index}) + 1),
            (fun(Target_N68320) -> (erlang:get({Target_N68320, '$class'})):remove(Target_N68320, MotionRectangles) end)((erlang:get({This, '$class'})):getMotionRectanglesVector(This)),
            (fun(Target_N68354) -> (erlang:get({Target_N68354, '$class'})):putF(Target_N68354, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N68447) -> (erlang:get({Target_N68447, '$class'})):putF(Target_N68447, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68526) -> (erlang:get({Target_N68526, '$class'})):put(Target_N68526, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

