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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.media.image.comparison.ImageComparisonResult
% import org.allbinary.media.image.comparison.ImageComparisonResultsEvent
% import org.allbinary.media.image.comparison.ImageComparisonResultsListener
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('MotionRectanglesWorker').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageComparisonResultsListener
-allbinary_super(['BasicEventHandler']).
-allbinary_implements(['ImageComparisonResultsListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageComparisonInfoVector}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, motionRectangleConstraintsInterface, undefined),
    allbinary_java:init_field(This, index, 0),
    allbinary_java:init_field(This, running, false),
    ok.


new(MotionRectangleConstraintsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MotionRectangleConstraintsInterface),
    This.

'$init'(This, MotionRectangleConstraintsInterface) ->
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        erlang:put({This, motionRectangleConstraintsInterface}, MotionRectangleConstraintsInterface).

onImageComparisonResultsEvent(This, ImageComparisonResultsEvent) ->
        (fun(Target_N66300) -> (erlang:get({Target_N66300, '$class'})):add(Target_N66300, ImageComparisonResultsEvent) end)(erlang:get({This, imageComparisonInfoVector})),
        (erlang:get({This, '$class'})):run(This).

onEvent(This, AllBinaryEventObject) ->
        (erlang:get({This, '$class'})):onImageComparisonResultsEvent(This, AllBinaryEventObject).

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running);
setRunning(This, Argument1) ->
    'BasicEventHandler':setRunning(This, Argument1).

run(This) ->
        try
            (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):putF(Target_N66624, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            ImageComparisonResultsEvent = (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):get(Target_N66804, 0) end)(erlang:get({This, imageComparisonInfoVector})),
            ImageComparisonInfo = (erlang:get({ImageComparisonResultsEvent, '$class'})):getImageComparisonResult(ImageComparisonResultsEvent),
            (fun(Target_N66920) -> (erlang:get({Target_N66920, '$class'})):putF(Target_N66920, (erlang:get({ImageComparisonInfo, '$class'})):toString(ImageComparisonInfo), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            AllMotionRectangles = 'AllMotionRectangles':new(ImageComparisonInfo),
            (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):add(Target_N67045, 'MotionRectanglesResultsFrameCacheable':new(AllMotionRectangles, (erlang:get({ImageComparisonInfo, '$class'})):getFrameTwo(ImageComparisonInfo))) end)('AllMotionRectanglesResultsCacheSingleton':getInstance()),
            ConsolidatedMotionRectangles = 'ConsolidateMotionRectangles':new(AllMotionRectangles),
            (fun(Target_N67172) -> (erlang:get({Target_N67172, '$class'})):add(Target_N67172, 'MotionRectanglesResultsFrameCacheable':new(ConsolidatedMotionRectangles, (erlang:get({ImageComparisonInfo, '$class'})):getFrameTwo(ImageComparisonInfo))) end)('ConsolidatedMotionRectanglesResultsCacheSingleton':getInstance()),
            ConstrainedMotionRectangles = 'ConstrainedMotionRectangles':new(erlang:get({This, motionRectangleConstraintsInterface}), ConsolidatedMotionRectangles),
            (erlang:get({ConstrainedMotionRectangles, '$class'})):applyMotionRectangleConstraints(ConstrainedMotionRectangles, ConsolidatedMotionRectangles),
            (fun(Target_N67341) -> (erlang:get({Target_N67341, '$class'})):add(Target_N67341, 'MotionRectanglesResultsFrameCacheable':new(ConstrainedMotionRectangles, (erlang:get({ImageComparisonInfo, '$class'})):getFrameTwo(ImageComparisonInfo))) end)('ConstrainedMotionRectanglesResultsCacheSingleton':getInstance()),
            (erlang:get({This, '$class'})):fireEvent(This, 'MotionRectanglesResultsEvent':new(This, (erlang:get({ImageComparisonInfo, '$class'})):getFrameTwo(ImageComparisonInfo), ConstrainedMotionRectangles)),
            (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):remove(Target_N67483, ImageComparisonResultsEvent) end)(erlang:get({This, imageComparisonInfoVector})),
            erlang:put({This, index}, erlang:get({This, index}) + 1),
            (fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):putF(Target_N67537, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (fun(Target_N67652) -> (erlang:get({Target_N67652, '$class'})):putF(Target_N67652, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):put(Target_N67731, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

