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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.media.image.cache.BufferedImageFrameCacheable
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('ScreenCaptureImagesWorker').
-allbinary_package('org.allbinary.input.media.image.capture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CaptureWorkerInterface
-allbinary_super(['BasicEventHandler']).
-allbinary_implements(['CaptureWorkerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, index}, 0),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, running, false),
    allbinary_java:init_field(This, screenScavangerRobot, undefined),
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
        erlang:put({This, screenScavangerRobot}, 'ScreenScavangerRobot':new()),
        erlang:put(allbinary_java:static_key('ScreenCaptureImagesWorker', index), 'ProcessingFrameIndexFactory':next()).

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running);
setRunning(This, Argument1) ->
    'BasicEventHandler':setRunning(This, Argument1).

% throws Exception
setThread(This, Thread) ->
        ok.

run(This) ->
        try
            (fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):putF(Target_N66303, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
                BufferedImage = array:get(0, (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):getScreenAsBufferedImages(Target_N66481) end)(erlang:get({This, screenScavangerRobot}))),
                Frame = erlang:get(allbinary_java:static_key('ScreenCaptureImagesWorker', index)),
                erlang:put(allbinary_java:static_key('ScreenCaptureImagesWorker', index), erlang:get(allbinary_java:static_key('ScreenCaptureImagesWorker', index)) + 1),
                (fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):add(Target_N66595, 'BufferedImageFrameCacheable':new(BufferedImage, Frame)) end)('CapturedBufferedImagesCacheSingleton':getInstance()),
                CapturedImageEvent = 'CapturedImageWorkerResultsEvent':new(This, Frame, BufferedImage),
                (erlang:get({This, '$class'})):fireEvent(This, CapturedImageEvent),
                (fun(Target_N66741) -> (erlang:get({Target_N66741, '$class'})):putF(Target_N66741, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                (erlang:get({This, '$class'})):setRunning(This, false),
                Loop();
            false -> ok end end)(),
            (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):putF(Target_N66867, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66946) -> (erlang:get({Target_N66946, '$class'})):put(Target_N66946, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

