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
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.image.AndroidImageUtil
% import org.allbinary.media.image.ImageModifierUtil

-module('AllBinaryFlickerAndroidImageRotationAnimation').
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
        erlang:put({This, increment}, trunc(((fun(Target_N66261) -> (erlang:get({Target_N66261, '$class'})):getAngleIncrement(Target_N66261) end)((fun(Target_N66268) -> (erlang:get({Target_N66268, '$class'})):getAngleIncrementInfo(Target_N66268) end)(erlang:get({This, angleInfo})))))).

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66446', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N66511) -> (erlang:get({Target_N66511, '$class'})):intValue(Target_N66511) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            (fun(Target_N66556) -> (erlang:get({Target_N66556, '$class'})):setColor(Target_N66556, erlang:get({This, originalImage}), (erlang:get({This, '$class'})):getImage(This), 0, BasicColor) end)(erlang:get({This, imageModifierUtil})),
            erlang:put({local, ?MODULE, 'N66446', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66446', changed}) of
            true ->
            (fun(Target_N66682) -> (erlang:get({Target_N66682, '$class'})):setRotate(Target_N66682, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

changeBasicColor(This, BasicColor) ->
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N66909', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N66909', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setAlpha(This, Alpha),
        (fun(Target_N67029) -> (erlang:get({Target_N67029, '$class'})):setAlpha(Target_N67029, erlang:get({This, originalImage}), (erlang:get({This, '$class'})):getImage(This), 0, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil})),
        case erlang:get({local, ?MODULE, 'N66909', changed}) of
            true ->
            (fun(Target_N67108) -> (erlang:get({Target_N67108, '$class'})):setRotate(Target_N67108, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'ImageBaseRotationAnimation':setAlpha(This, Argument1).

nextRotation(This) ->
        'ImageBaseRotationAnimation':nextRotation(This),
        (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):setRotate(Target_N67268, float(erlang:get({This, increment})), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

previousRotation(This) ->
        'ImageBaseRotationAnimation':previousRotation(This),
        (fun(Target_N67425) -> (erlang:get({Target_N67425, '$class'})):setRotate(Target_N67425, float((-erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

updateImage(This) ->
        (fun(Target_N67572) -> (erlang:get({Target_N67572, '$class'})):rotate(Target_N67572, (erlang:get({This, '$class'})):getImage(This), erlang:get({This, originalImage}), erlang:get({This, matrix}), erlang:get({erlang:get({This, imageModifierUtil}), paint})) end)(erlang:get({This, androidImageUtil})).

setFrame(This, Index) when is_integer(Index) ->
        CurrentFrame = (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):getIndex(Target_N67681) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N67719) -> (erlang:get({Target_N67719, '$class'})):setIndex(Target_N67719, Index) end)(erlang:get({This, circularIndexUtil})),
        NewFrame = (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):getIndex(Target_N67772) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N67806) -> (erlang:get({Target_N67806, '$class'})):adjustAngle(Target_N67806, NewFrame) end)(erlang:get({This, angleInfo})),
        (fun(Target_N67844) -> (erlang:get({Target_N67844, '$class'})):setRotate(Target_N67844, (float(((NewFrame - CurrentFrame))) * float(erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This);
setFrame(This, Argument1) ->
    'ImageBaseRotationAnimation':setFrame(This, Argument1).

