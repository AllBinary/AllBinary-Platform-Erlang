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
% package org.allbinary.media.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.microemu.device.playn.PlaynImmutableImage
% import org.microemu.device.playn.PlaynMutableImage
% import playn.core.CanvasImage
% import playn.core.CanvasSurface

-module('ImageScaleUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageScaleUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageScaleUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
createImage2(This, ImageCache, OriginalImage, ScaleNominatorX, ScaleDenominatorX, ScaleNominatorY, ScaleDenominatorY, Cached) when is_number(ScaleNominatorX), is_number(ScaleDenominatorX), is_number(ScaleNominatorY), is_number(ScaleDenominatorY), is_boolean(Cached) ->
        (erlang:get({This, '$class'})):createImage3(This, ImageCache, OriginalImage, ScaleNominatorX, ScaleDenominatorX, ScaleNominatorY, ScaleDenominatorY, Cached, true).

% throws Exception
createImage3(This, ImageCache, OriginalImage, ScaleNominatorX, ScaleDenominatorX, ScaleNominatorY, ScaleDenominatorY, Cached, Mutable) when is_number(ScaleNominatorX), is_number(ScaleDenominatorX), is_number(ScaleNominatorY), is_number(ScaleDenominatorY), is_boolean(Cached), is_boolean(Mutable) ->
        ScaleX = (ScaleNominatorX / ScaleDenominatorX),
        ScaleY = (ScaleNominatorY / ScaleDenominatorY),
        (erlang:get({This, '$class'})):createImage(This, ImageCache, OriginalImage, ScaleX, ScaleY, Cached).

% throws Exception
createImage(This, ImageCache, OriginalImage, ScaleX, ScaleY, Cached) when is_number(ScaleX), is_number(ScaleY), is_boolean(Cached) ->
        (erlang:get({This, '$class'})):createImageInternal(This, OriginalImage, ScaleX, ScaleY).

% throws Exception
createImageInternal(This, OriginalImage, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        try
        Image = (fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):getInstance(Target_N66747, trunc((((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * ScaleX))), trunc((((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) * ScaleY)))) end)('ImageCreationUtil':getInstance()),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N66721', originalPlayNImage}, undefined),
            case (erlang:get({OriginalImage, '$class'})):isMutable(OriginalImage) of
                true ->
                erlang:put({local, ?MODULE, 'N66721', originalHTMLImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N66721', originalPlayNImage}, (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):getImage(Target_N67203) end)(erlang:get({local, ?MODULE, 'N66721', originalHTMLImage})));
                false ->
                erlang:put({local, ?MODULE, 'N66721', originalHTMLImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N66721', originalPlayNImage}, (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):getImage(Target_N67077) end)(erlang:get({local, ?MODULE, 'N66721', originalHTMLImage})))
            end,
            HtmlImage = Image,
            CanvasImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
            CanvasSurface = (erlang:get({HtmlImage, '$class'})):getCanvasSurface(HtmlImage, CanvasImage),
            (erlang:get({CanvasSurface, '$class'})):drawImage(CanvasSurface, erlang:get({local, ?MODULE, 'N66721', originalPlayNImage}), 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, (fun(Target_N67502) -> (erlang:get({Target_N67502, '$class'})):width(Target_N67502) end)(erlang:get({local, ?MODULE, 'N66721', originalPlayNImage})), (fun(Target_N67518) -> (erlang:get({Target_N67518, '$class'})):height(Target_N67518) end)(erlang:get({local, ?MODULE, 'N66721', originalPlayNImage}))),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

