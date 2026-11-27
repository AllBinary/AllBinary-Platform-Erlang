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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.math.AngleInfo
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageModifierUtil
% import org.allbinary.media.image.ImageRotationUtil
% import org.microemu.device.playn.PlaynMutableImage
% import playn.core.Canvas
% import playn.core.ImageImpl
% import playn.core.PlayN
% import playn.html.HtmlGraphics
% import playn.html.HtmlImage

-module('AllBinaryHTMLImageRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageBaseRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageBaseRotationAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageRotationUtil}, 'ImageRotationUtil':getInstance()),
    erlang:put({This, imageModifierUtil}, 'ImageModifierUtil':getInstanceOrCreate()),
    allbinary_java:init_field(This, originalImage, undefined),
    erlang:put({This, twoImages}, array:new(2, {default, undefined})),
    erlang:put({This, canvasSurfaceArray}, array:new(2, {default, undefined})),
    allbinary_java:init_field(This, imageToShow, undefined),
    allbinary_java:init_field(This, bufferedImageIndex, 0),
    erlang:put({This, alphaProcessor}, 'AlphaBaseProcessor':getInstance()),
    ok.


new(OriginalImage, Image, AngleInfo, TotalAngle, AnimationBehavior) when is_integer(TotalAngle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OriginalImage, Image, AngleInfo, TotalAngle, AnimationBehavior),
    This.

'$init'(This, OriginalImage, Image, AngleInfo, TotalAngle, AnimationBehavior) when is_integer(TotalAngle) ->
        'ImageBaseRotationAnimation':'$init'(This, Image, AngleInfo, TotalAngle, AnimationBehavior),
        init_fields(This),
        erlang:put({This, originalImage}, OriginalImage),
        erlang:put({This, imageToShow}, Image),
        erlang:put({This, twoImages}, array:set(0, Image, erlang:get({This, twoImages}))),
        erlang:put({This, twoImages}, array:set(1, (fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):createImage(Target_N66487, Image) end)('ImageCopyUtil':getInstance()), erlang:get({This, twoImages}))),
        erlang:put({This, canvasSurfaceArray}, array:set(0, (erlang:get({This, '$class'})):getCanvasSurface(This, array:get(0, erlang:get({This, twoImages}))), erlang:get({This, canvasSurfaceArray}))),
        erlang:put({This, canvasSurfaceArray}, array:set(1, (erlang:get({This, '$class'})):getCanvasSurface(This, array:get(1, erlang:get({This, twoImages}))), erlang:get({This, canvasSurfaceArray}))).

getCanvasSurface(This, Image) ->
        HtmlImage = Image,
        CanvasImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
        PlayN = 'PlayN':getInstance(),
        HtmlGraphics = (erlang:get({PlayN, '$class'})):graphics(PlayN),
        Canvas = (erlang:get({HtmlGraphics, '$class'})):get(HtmlGraphics, CanvasImage),
        (erlang:get({Canvas, '$class'})):translate(Canvas, allbinary_java:divide((fun(Target_N67129) -> (erlang:get({Target_N67129, '$class'})):getWidth(Target_N67129) end)(erlang:get({This, originalImage})), 2), allbinary_java:divide((fun(Target_N67157) -> (erlang:get({Target_N67157, '$class'})):getHeight(Target_N67157) end)(erlang:get({This, originalImage})), 2)),
        Canvas.

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N67246', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N67311) -> (erlang:get({Target_N67311, '$class'})):intValue(Target_N67311) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            erlang:put({local, ?MODULE, 'N67246', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N67246', changed}) of
            true ->
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N67481', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N67481', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setAlpha(This, Alpha),
        case erlang:get({local, ?MODULE, 'N67481', changed}) of
            true ->
            erlang:put({This, alphaProcessor}, 'AlphaProcessor':getInstance()),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'ImageBaseRotationAnimation':setAlpha(This, Argument1).

nextRotation(This) ->
        'ImageBaseRotationAnimation':nextRotation(This),
        (erlang:get({This, '$class'})):updateImage(This).

previousRotation(This) ->
        'ImageBaseRotationAnimation':previousRotation(This),
        (erlang:get({This, '$class'})):updateImage(This).

updateImage(This) ->
        CanvasSurface = array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, canvasSurfaceArray})),
        (erlang:get({CanvasSurface, '$class'})):save(CanvasSurface),
        (fun(Target_N67909) -> (erlang:get({Target_N67909, '$class'})):rotateImageCanvasSurfaceClear(Target_N67909, erlang:get({This, originalImage}), array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), CanvasSurface, ((fun(Target_N67978) -> (erlang:get({Target_N67978, '$class'})):getAngle(Target_N67978) end)(erlang:get({This, angleInfo})) + 90)) end)(erlang:get({This, imageRotationUtil})),
        (fun(Target_N68008) -> (erlang:get({Target_N68008, '$class'})):setAlpha(Target_N68008, erlang:get({This, imageModifierUtil}), erlang:get({This, originalImage}), array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), erlang:get({This, alphaP})) end)(erlang:get({This, alphaProcessor})),
        (fun(Target_N68093) -> (erlang:get({Target_N68093, '$class'})):drawImage(Target_N68093, erlang:get({This, originalImage}), erlang:get({This, imageToShow}), CanvasSurface) end)(erlang:get({This, imageRotationUtil})),
        (erlang:get({CanvasSurface, '$class'})):restore(CanvasSurface),
        (erlang:get({This, '$class'})):swap(This).

setFrame(This, Index) when is_integer(Index) ->
        'ImageBaseRotationAnimation':setFrame(This, Index),
        (erlang:get({This, '$class'})):updateImage(This);
setFrame(This, Argument1) ->
    'ImageBaseRotationAnimation':setFrame(This, Argument1).

swap(This) ->
        erlang:put({This, imageToShow}, array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages}))),
        case (erlang:get({This, bufferedImageIndex}) =:= 0) of
            true ->
            erlang:put({This, bufferedImageIndex}, 1);
            false ->
            erlang:put({This, bufferedImageIndex}, 0)
        end.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, imageToShow}), X, Y, erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageBaseRotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

