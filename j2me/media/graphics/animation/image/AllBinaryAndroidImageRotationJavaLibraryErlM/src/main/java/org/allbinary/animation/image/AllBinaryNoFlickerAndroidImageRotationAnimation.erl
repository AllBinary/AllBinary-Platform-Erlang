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
% import android.graphics.Matrix
% import javax.microedition.lcdui.Image
% import javax.microedition.lcdui.Graphics
% import org.allbinary.math.AngleInfo
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.media.image.AndroidImageUtil
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageModifierUtil

-module('AllBinaryNoFlickerAndroidImageRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageBaseRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageBaseRotationAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageModifierUtil}, 'ImageModifierUtil':getInstanceOrCreate()),
    erlang:put({This, androidImageUtil}, 'AndroidImageUtil':getInstance()),
    erlang:put({This, matrix}, 'Matrix':new()),
    allbinary_java:init_field(This, halfWidth, 0),
    allbinary_java:init_field(This, halfHeight, 0),
    allbinary_java:init_field(This, increment, 0),
    allbinary_java:init_field(This, originalImage, undefined),
    erlang:put({This, twoImages}, array:new(2, {default, undefined})),
    allbinary_java:init_field(This, imageToShow, undefined),
    allbinary_java:init_field(This, bufferedImageIndex, 0),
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
        erlang:put({This, halfWidth}, (((erlang:get({Image, '$class'})):getWidth(Image) bsr 1))),
        erlang:put({This, halfHeight}, (((erlang:get({Image, '$class'})):getHeight(Image) bsr 1))),
        erlang:put({This, increment}, trunc(((fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):getAngleIncrement(Target_N66432) end)((fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):getAngleIncrementInfo(Target_N66439) end)(erlang:get({This, angleInfo})))))),
        erlang:put({This, imageToShow}, Image),
        erlang:put({This, twoImages}, array:set(0, Image, erlang:get({This, twoImages}))),
        erlang:put({This, twoImages}, array:set(1, (fun(Target_N66561) -> (erlang:get({Target_N66561, '$class'})):createImage(Target_N66561, Image) end)('ImageCopyUtil':getInstance()), erlang:get({This, twoImages}))).

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66742', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):intValue(Target_N66807) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            (fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):setColor(Target_N66852, erlang:get({This, originalImage}), erlang:get({This, imageToShow}), 0, BasicColor) end)(erlang:get({This, imageModifierUtil})),
            erlang:put({local, ?MODULE, 'N66742', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66742', changed}) of
            true ->
            (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):setRotate(Target_N66978, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

changeBasicColor(This, BasicColor) ->
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N67205', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N67205', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setAlpha(This, Alpha),
        (fun(Target_N67325) -> (erlang:get({Target_N67325, '$class'})):setAlpha(Target_N67325, erlang:get({This, originalImage}), erlang:get({This, imageToShow}), 0, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil})),
        case erlang:get({local, ?MODULE, 'N67205', changed}) of
            true ->
            (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):setRotate(Target_N67404, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'ImageBaseRotationAnimation':setAlpha(This, Argument1).

nextRotation(This) ->
        'ImageBaseRotationAnimation':nextRotation(This),
        (fun(Target_N67564) -> (erlang:get({Target_N67564, '$class'})):setRotate(Target_N67564, float(erlang:get({This, increment})), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

previousRotation(This) ->
        'ImageBaseRotationAnimation':previousRotation(This),
        (fun(Target_N67721) -> (erlang:get({Target_N67721, '$class'})):setRotate(Target_N67721, float((-erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

updateImage(This) ->
        (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):rotate(Target_N67868, array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), erlang:get({This, originalImage}), erlang:get({This, matrix}), erlang:get({erlang:get({This, imageModifierUtil}), paint})) end)(erlang:get({This, androidImageUtil})),
        (erlang:get({This, '$class'})):swap(This).

setFrame(This, Index) when is_integer(Index) ->
        CurrentFrame = (fun(Target_N68007) -> (erlang:get({Target_N68007, '$class'})):getIndex(Target_N68007) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N68045) -> (erlang:get({Target_N68045, '$class'})):setIndex(Target_N68045, Index) end)(erlang:get({This, circularIndexUtil})),
        NewFrame = (fun(Target_N68098) -> (erlang:get({Target_N68098, '$class'})):getIndex(Target_N68098) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N68132) -> (erlang:get({Target_N68132, '$class'})):adjustAngle(Target_N68132, NewFrame) end)(erlang:get({This, angleInfo})),
        (fun(Target_N68170) -> (erlang:get({Target_N68170, '$class'})):setRotate(Target_N68170, (float(((NewFrame - CurrentFrame))) * float(erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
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

