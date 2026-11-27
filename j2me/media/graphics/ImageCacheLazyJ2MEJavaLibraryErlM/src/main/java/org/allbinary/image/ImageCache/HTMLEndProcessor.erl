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
% package org.allbinary.image.ImageCache
% import java.io.InputStream
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.J2MEUtil
% import org.allbinary.TsUtil
% import org.allbinary.animation.image.LazyImageRotationAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.canvas.Processor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.gd.resource.GDLazyResources
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.system.Memory
% import org.allbinary.thread.BaseImageLoadingProcessor
% import org.allbinary.thread.ConcurrentImageLoadingProcessor
% import org.allbinary.thread.SynchObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.ABSystemWrapper
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCache.NotHTMLEndProcessor

-module('HTMLEndProcessor').
-allbinary_package('org.allbinary.image.ImageCache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


process(This) ->
        Size = erlang:get({erlang:get({erlang:get({This, jouter}), gdResources}), currentLayoutRequiredTotal}),
        case (Size =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66391', progressCanvas}, 'ProgressCanvasFactory':getInstance()),
            (fun(Target_N66712) -> (erlang:get({Target_N66712, '$class'})):endIfPaintedSinceStart(Target_N66712) end)(erlang:get({local, ?MODULE, 'N66391', progressCanvas}));
            false ->
            case (erlang:get({erlang:get({This, jouter}), totalLoaded}) > (Size div 12)) of
            true ->
            erlang:put({local, ?MODULE, 'N66391', progressCanvas}, 'ProgressCanvasFactory':getInstance()),
            (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):endIfPaintedSinceStart(Target_N66586) end)(erlang:get({local, ?MODULE, 'N66391', progressCanvas})),
            erlang:put({erlang:get({This, jouter}), endProcessor}, 'NotHTMLEndProcessor':new(erlang:get({This, jouter})));
            false -> ok
        end
        end.

new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    'Processor':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

