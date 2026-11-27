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
% import playn.core.CanvasImage
% import playn.core.CanvasSurface

-module('ImageRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageRotationUtil':new()),
    ok.

init_fields(This) ->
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
            CanvasSurface = (erlang:get({HtmlImage, '$class'})):getCanvasSurface(HtmlImage, CanvasImage),
            (erlang:get({CanvasSurface, '$class'})):translate(CanvasSurface, allbinary_java:divide((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), 2), allbinary_java:divide((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage), 2)),
            Image2 = (erlang:get({This, '$class'})):rotateImageCanvasSurface(This, OriginalImage, Image, CanvasSurface, TotalAngle),
            (erlang:get({This, '$class'})):drawImage(This, OriginalImage, Image, CanvasSurface),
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
        erlang:put({local, ?MODULE, 'N66999', originalPlayNImage}, undefined),
        case (erlang:get({OriginalImage, '$class'})):isMutable(OriginalImage) of
            true ->
            erlang:put({local, ?MODULE, 'N66999', originalHTMLImage}, OriginalImage),
            erlang:put({local, ?MODULE, 'N66999', originalPlayNImage}, (fun(Target_N67279) -> (erlang:get({Target_N67279, '$class'})):getImage(Target_N67279) end)(erlang:get({local, ?MODULE, 'N66999', originalHTMLImage})));
            false ->
            erlang:put({local, ?MODULE, 'N66999', originalHTMLImage}, OriginalImage),
            erlang:put({local, ?MODULE, 'N66999', originalPlayNImage}, (fun(Target_N67153) -> (erlang:get({Target_N67153, '$class'})):getImage(Target_N67153) end)(erlang:get({local, ?MODULE, 'N66999', originalHTMLImage})))
        end,
        (erlang:get({CanvasSurface, '$class'})):drawImage(CanvasSurface, erlang:get({local, ?MODULE, 'N66999', originalPlayNImage}), allbinary_java:divide((-(erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)), 2), allbinary_java:divide((-(erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)), 2)).

% throws Exception
createRotatedImage(This, OriginalImage, RotationInDegrees) when is_integer(RotationInDegrees) ->
        Image = (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):createImageWH(Target_N67536, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)('ImageCreationUtil':getInstance()),
        RotatedImage = (erlang:get({This, '$class'})):rotateImage(This, OriginalImage, Image, RotationInDegrees),
        case (RotatedImage =:= undefined) of
            true ->
            erlang:error({'Exception', "Not Mutable"});
            false -> ok
        end,
        RotatedImage.

