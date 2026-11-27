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
% import javax.microedition.lcdui.MidpImage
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
        erlang:put({This, increment}, trunc(((fun(Target_N66437) -> (erlang:get({Target_N66437, '$class'})):getAngleIncrement(Target_N66437) end)((fun(Target_N66444) -> (erlang:get({Target_N66444, '$class'})):getAngleIncrementInfo(Target_N66444) end)(erlang:get({This, angleInfo})))))),
        erlang:put({This, imageToShow}, Image),
        erlang:put({This, twoImages}, array:set(0, Image, erlang:get({This, twoImages}))),
        erlang:put({This, twoImages}, array:set(1, (fun(Target_N66566) -> (erlang:get({Target_N66566, '$class'})):createImage(Target_N66566, Image) end)('ImageCopyUtil':getInstance()), erlang:get({This, twoImages}))).

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66749', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N66814) -> (erlang:get({Target_N66814, '$class'})):intValue(Target_N66814) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            (fun(Target_N66859) -> (erlang:get({Target_N66859, '$class'})):setColor(Target_N66859, erlang:get({This, originalImage}), erlang:get({This, imageToShow}), 0, BasicColor) end)(erlang:get({This, imageModifierUtil})),
            erlang:put({local, ?MODULE, 'N66749', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66749', changed}) of
            true ->
            (fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):setRotate(Target_N66985, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

changeBasicColor(This, BasicColor) ->
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N67212', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N67212', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setAlpha(This, Alpha),
        (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):setAlpha(Target_N67332, erlang:get({This, originalImage}), erlang:get({This, imageToShow}), 0, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil})),
        case erlang:get({local, ?MODULE, 'N67212', changed}) of
            true ->
            (fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):setRotate(Target_N67411, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'ImageBaseRotationAnimation':setAlpha(This, Argument1).

nextRotation(This) ->
        'ImageBaseRotationAnimation':nextRotation(This),
        (fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):setRotate(Target_N67571, float(erlang:get({This, increment})), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

previousRotation(This) ->
        'ImageBaseRotationAnimation':previousRotation(This),
        (fun(Target_N67728) -> (erlang:get({Target_N67728, '$class'})):setRotate(Target_N67728, float((-erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

updateImage(This) ->
        (fun(Target_N67875) -> (erlang:get({Target_N67875, '$class'})):rotate(Target_N67875, array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), erlang:get({This, originalImage}), erlang:get({This, matrix}), erlang:get({erlang:get({This, imageModifierUtil}), paint})) end)(erlang:get({This, androidImageUtil})),
        (erlang:get({This, '$class'})):swap(This).

setFrame(This, Index) when is_integer(Index) ->
        CurrentFrame = (fun(Target_N68014) -> (erlang:get({Target_N68014, '$class'})):getIndex(Target_N68014) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N68052) -> (erlang:get({Target_N68052, '$class'})):setIndex(Target_N68052, Index) end)(erlang:get({This, circularIndexUtil})),
        NewFrame = (fun(Target_N68105) -> (erlang:get({Target_N68105, '$class'})):getIndex(Target_N68105) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N68139) -> (erlang:get({Target_N68139, '$class'})):adjustAngle(Target_N68139, NewFrame) end)(erlang:get({This, angleInfo})),
        (fun(Target_N68177) -> (erlang:get({Target_N68177, '$class'})):setRotate(Target_N68177, (float(((NewFrame - CurrentFrame))) * float(erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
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

