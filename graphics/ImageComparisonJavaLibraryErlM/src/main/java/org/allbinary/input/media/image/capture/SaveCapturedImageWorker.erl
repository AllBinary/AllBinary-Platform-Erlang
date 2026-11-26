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
% package org.allbinary.input.media.image.capture
% import java.awt.image.BufferedImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('SaveCapturedImageWorker').
-allbinary_package('org.allbinary.input.media.image.capture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CapturedImageWorkerResultsListener
-allbinary_super(['BasicEventHandler']).
-allbinary_implements(['CapturedImageWorkerResultsListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, running, false),
    erlang:put({This, capturedImageWorkerResultsEventVector}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        ok.

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running);
setRunning(This, Argument1) ->
    'BasicEventHandler':setRunning(This, Argument1).

onCaptureEvent(This, CapturedImageEvent) ->
        (fun(Target_N66226) -> (erlang:get({Target_N66226, '$class'})):add(Target_N66226, CapturedImageEvent) end)(erlang:get({This, capturedImageWorkerResultsEventVector})),
        (erlang:get({This, '$class'})):run(This).

onEvent(This, AllBinaryEventObject) ->
        (erlang:get({This, '$class'})):onCaptureEvent(This, AllBinaryEventObject).

run(This) ->
        try
            (fun(Target_N66411) -> (erlang:get({Target_N66411, '$class'})):putF(Target_N66411, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            CapturedImageWorkerResultsEvent = ((fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):get(Target_N66580, 0) end)(erlang:get({This, capturedImageWorkerResultsEventVector}))),
            ScreenBufferedImage = (erlang:get({CapturedImageWorkerResultsEvent, '$class'})):getBufferedImage(CapturedImageWorkerResultsEvent),
            (fun(Target_N66678) -> (erlang:get({Target_N66678, '$class'})):save(Target_N66678, ScreenBufferedImage, (erlang:get({CapturedImageWorkerResultsEvent, '$class'})):getFrame(CapturedImageWorkerResultsEvent)) end)('CapturedImageInputOutput':new()),
            (fun(Target_N66729) -> (erlang:get({Target_N66729, '$class'})):remove(Target_N66729, CapturedImageWorkerResultsEvent) end)(erlang:get({This, capturedImageWorkerResultsEventVector})),
            (fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):putF(Target_N66763, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):putF(Target_N66878, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):put(Target_N66957, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

