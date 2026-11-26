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
% package org.allbinary.input.automation.module.generic
% import java.awt.image.BufferedImage
% import java.io.File
% import javax.imageio.ImageIO
% import org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType
% import org.allbinary.input.media.image.capture.CaptureWorkerInterface
% import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton
% import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent
% import org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory
% import org.allbinary.input.media.image.capture.ScreenScavangerRobot
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.number.LongUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.logic.visual.media.MediaDataFactory
% import org.allbinary.media.image.cache.BufferedImageFrameCacheable
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('SavedCaptureImagesWorker').
-allbinary_package('org.allbinary.input.automation.module.generic').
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
    allbinary_java:init_field(This, savedCaptureGenericProfileDataWorkerType, undefined),
    ok.


new(SavedCaptureGenericProfileDataWorkerType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SavedCaptureGenericProfileDataWorkerType),
    This.

'$init'(This, SavedCaptureGenericProfileDataWorkerType) ->
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        erlang:put({This, savedCaptureGenericProfileDataWorkerType}, SavedCaptureGenericProfileDataWorkerType),
        erlang:put({This, screenScavangerRobot}, 'ScreenScavangerRobot':new()),
        erlang:put(allbinary_java:static_key('SavedCaptureImagesWorker', index), 'ProcessingFrameIndexFactory':next()).

% throws Exception
setThread(This, Thread) ->
        ok.

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running);
setRunning(This, Argument1) ->
    'BasicEventHandler':setRunning(This, Argument1).

run(This) ->
        try
            (fun(Target_N66774) -> (erlang:get({Target_N66774, '$class'})):putF(Target_N66774, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
                Frame = erlang:get(allbinary_java:static_key('SavedCaptureImagesWorker', index)),
                FilePathStringBuffer = 'StringMaker':new(),
                (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, (fun(Target_N67043) -> (erlang:get({Target_N67043, '$class'})):getPath(Target_N67043) end)(erlang:get({This, savedCaptureGenericProfileDataWorkerType}))),
                (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, 'LongUtil':fillIn((erlang:get({Frame, '$class'})):toString(Frame))),
                (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):getExtension(Target_N67143) end)(erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))),
                FilePath = (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer),
                (fun(Target_N67224) -> (erlang:get({Target_N67224, '$class'})):putF(Target_N67224, allbinary_java:string_concat(["Loading Image File Path: ", FilePath]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                File = 'JavaFile':new(FilePath),
                case (erlang:get({File, '$class'})):isFile(File) of
                    true ->
                    BufferedImage = 'ImageIO':read(File),
                    erlang:put(allbinary_java:static_key('SavedCaptureImagesWorker', index), erlang:get(allbinary_java:static_key('SavedCaptureImagesWorker', index)) + 1),
                    (fun(Target_N67514) -> (erlang:get({Target_N67514, '$class'})):add(Target_N67514, 'BufferedImageFrameCacheable':new(BufferedImage, Frame)) end)('CapturedBufferedImagesCacheSingleton':getInstance()),
                    CapturedImageEvent = 'CapturedImageWorkerResultsEvent':new(This, Frame, BufferedImage),
                    (erlang:get({This, '$class'})):fireEvent(This, CapturedImageEvent);
                    false ->
                    (fun(Target_N67363) -> (erlang:get({Target_N67363, '$class'})):putF(Target_N67363, allbinary_java:string_concat(["Could Not Load File: ", FilePath]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
                end,
                (fun(Target_N67666) -> (erlang:get({Target_N67666, '$class'})):putF(Target_N67666, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                (erlang:get({This, '$class'})):setRunning(This, false),
                Loop();
            false -> ok end end)(),
            (fun(Target_N67795) -> (erlang:get({Target_N67795, '$class'})):putF(Target_N67795, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):put(Target_N67874, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

