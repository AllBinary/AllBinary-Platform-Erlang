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
% import org.microemu.device.playn.PlaynImmutableImage
% import org.microemu.device.playn.PlaynMutableImage
% import playn.core.Canvas
% import playn.core.CoreImage
% import playn.core.ImageImpl
% import playn.html.HTMLPlaynUtil

-module('ImageRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageRotationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, playnUtil}, 'HTMLPlaynUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageRotationUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

rotateImage(This, OriginalImage, Image, TotalAngle) when is_integer(TotalAngle) ->
        try
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            HtmlImage = Image,
            CanvasImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
            Canvas = (fun(Target_N66105) -> (erlang:get({Target_N66105, '$class'})):getCanvas(Target_N66105, CanvasImage) end)(erlang:get({This, playnUtil})),
            (erlang:get({Canvas, '$class'})):save(Canvas),
            (erlang:get({Canvas, '$class'})):clear(Canvas),
            (erlang:get({Canvas, '$class'})):translate(Canvas, allbinary_java:divide((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), 2), allbinary_java:divide((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage), 2)),
            Image2 = (erlang:get({This, '$class'})):rotateImageCanvasSurface(This, OriginalImage, Image, Canvas, TotalAngle),
            (erlang:get({This, '$class'})):drawImage(This, OriginalImage, Image, Canvas),
            (erlang:get({Canvas, '$class'})):restore(Canvas),
            throw({'$return', Image2});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

rotateImageCanvasSurfaceClear(This, OriginalImage, Image, CanvasSurface, TotalAngle) when is_integer(TotalAngle) ->
        try
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            (erlang:get({CanvasSurface, '$class'})):translate(CanvasSurface, allbinary_java:divide((-(erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)), 2), allbinary_java:divide((-(erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)), 2)),
            (erlang:get({CanvasSurface, '$class'})):clear(CanvasSurface),
            (erlang:get({CanvasSurface, '$class'})):translate(CanvasSurface, allbinary_java:divide((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), 2), allbinary_java:divide((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage), 2)),
            throw({'$return', (erlang:get({This, '$class'})):rotateImageCanvasSurface(This, OriginalImage, Image, CanvasSurface, TotalAngle)});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

rotateImageCanvasSurface(This, OriginalImage, Image, CanvasSurface, TotalAngle) when is_integer(TotalAngle) ->
        try
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            (erlang:get({CanvasSurface, '$class'})):rotate(CanvasSurface, float(((TotalAngle) * math:pi() / 180))),
            throw({'$return', Image});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drawImage(This, OriginalImage, Image, CanvasSurface) ->
        erlang:put({local, ?MODULE, 'N67156', originalPlayNImage}, undefined),
        case (erlang:get({OriginalImage, '$class'})):isMutable(OriginalImage) of
            true ->
            erlang:put({local, ?MODULE, 'N67156', originalHTMLImage}, OriginalImage),
            erlang:put({local, ?MODULE, 'N67156', originalPlayNImage}, (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):getImage(Target_N67404) end)(erlang:get({local, ?MODULE, 'N67156', originalHTMLImage})));
            false ->
            erlang:put({local, ?MODULE, 'N67156', originalHTMLImage}, OriginalImage),
            erlang:put({local, ?MODULE, 'N67156', originalPlayNImage}, (fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):getImage(Target_N67294) end)(erlang:get({local, ?MODULE, 'N67156', originalHTMLImage})))
        end,
        (erlang:get({CanvasSurface, '$class'})):draw(CanvasSurface, erlang:get({local, ?MODULE, 'N67156', originalPlayNImage}), allbinary_java:divide((-(erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)), 2), allbinary_java:divide((-(erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)), 2)).

% throws Exception
createRotatedImage(This, OriginalImage, RotationInDegrees) when is_integer(RotationInDegrees) ->
        Image = (fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):createImageWH(Target_N67645, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)('ImageCreationUtil':getInstance()),
        RotatedImage = (erlang:get({This, '$class'})):rotateImage(This, OriginalImage, Image, RotationInDegrees),
        case (RotatedImage =:= undefined) of
            true ->
            erlang:error({'Exception', "Not Mutable"});
            false -> ok
        end,
        RotatedImage.

