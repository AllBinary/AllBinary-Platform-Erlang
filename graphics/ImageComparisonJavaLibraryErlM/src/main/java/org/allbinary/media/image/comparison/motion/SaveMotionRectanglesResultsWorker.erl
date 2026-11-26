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
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('SaveMotionRectanglesResultsWorker').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MotionRectanglesResultsListener
-allbinary_implements(['MotionRectanglesResultsListener']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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

onMotionRectanglesImageComparisonResultsEvent(This, MotionRectanglesResultsEvent) ->
        (fun(Target_N66090) -> (erlang:get({Target_N66090, '$class'})):add(Target_N66090, MotionRectanglesResultsEvent) end)((erlang:get({This, '$class'})):getMotionRectanglesVector(This)),
        (erlang:get({This, '$class'})):run(This).

onEvent(This, AllBinaryEventObject) ->
        (erlang:get({This, '$class'})):onMotionRectanglesImageComparisonResultsEvent(This, AllBinaryEventObject).

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running).

run(This) ->
        try
            (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):putF(Target_N66393, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            MotionRectanglesResultsEvent = (fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):get(Target_N66559, 0) end)((erlang:get({This, '$class'})):getMotionRectanglesVector(This)),
            MotionRectangles = (erlang:get({MotionRectanglesResultsEvent, '$class'})):getMotionRectangles(MotionRectanglesResultsEvent),
            (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):save(Target_N66656, MotionRectangles, (erlang:get({MotionRectanglesResultsEvent, '$class'})):getFrame(MotionRectanglesResultsEvent)) end)('MotionRectanglesImageInputOutput':new()),
            (fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):remove(Target_N66707, MotionRectangles) end)((erlang:get({This, '$class'})):getMotionRectanglesVector(This)),
            (fun(Target_N66741) -> (erlang:get({Target_N66741, '$class'})):putF(Target_N66741, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):putF(Target_N66834, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66913) -> (erlang:get({Target_N66913, '$class'})):put(Target_N66913, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

