% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.ScaleProperties
% import org.allbinary.util.CircularIndexUtil

-module('LazyImageRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RotationAnimation', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SET_REAL_ANIMATION'}, "setRealAnimation"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, layoutIndex, 0),
    allbinary_java:init_field(This, instanceId, 0),
    allbinary_java:init_field(This, animationInterfaceFactoryInterface, undefined),
    allbinary_java:init_field(This, 'NULL_INDEX_ANIMATION', undefined),
    allbinary_java:init_field(This, animation, undefined),
    erlang:put({This, scaleProperties}, erlang:get(allbinary_java:static_key('ScaleProperties', instance))),
    ok.


new(LayoutIndex, InstanceId, ScaleProperties, AnimationInterfaceFactoryInterface, AnimationBehavior) when is_integer(LayoutIndex), is_integer(InstanceId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayoutIndex, InstanceId, ScaleProperties, AnimationInterfaceFactoryInterface, AnimationBehavior),
    This.

'$init'(This, LayoutIndex, InstanceId, ScaleProperties, AnimationInterfaceFactoryInterface, AnimationBehavior) when is_integer(LayoutIndex), is_integer(InstanceId) ->
        'RotationAnimation':'$init'(This, 'AngleInfo':getInstance(erlang:get({'AngleFactory':getInstance(), 'QUARTER_TOTAL_ANGLE'})), 'CircularIndexUtil':createInstance(4), AnimationBehavior),
        init_fields(This),
        erlang:put({This, layoutIndex}, LayoutIndex),
        erlang:put({This, instanceId}, InstanceId),
        erlang:put({This, animationInterfaceFactoryInterface}, AnimationInterfaceFactoryInterface),
        ImageCache = 'ImageCacheFactory':getInstance(),
        (erlang:get({ImageCache, '$class'})):add(ImageCache, This),
        erlang:put({This, scaleProperties}, ScaleProperties),
        erlang:put({This, 'NULL_INDEX_ANIMATION'}, (fun(Target_N66602) -> (erlang:get({Target_N66602, '$class'})):getInstance(Target_N66602, 0) end)('NullRotationAnimationFactory':getFactoryInstance())),
        ok % Java nested type ActualRotationAnimation: move it to its own module
,
        erlang:put({This, animation}, 'ActualRotationAnimation':new(This)).

setRealAnimation(This) ->
        try
            Animation = erlang:get({This, animation}),
            (fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):setInitialScale(Target_N68032, erlang:get({This, scaleProperties})) end)(erlang:get({This, animationInterfaceFactoryInterface})),
            erlang:put({This, animation}, (fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):getInstance(Target_N68087, erlang:get({This, instanceId})) end)(erlang:get({This, animationInterfaceFactoryInterface}))),
            (fun(Target_N68134) -> (erlang:get({Target_N68134, '$class'})):setState(Target_N68134, Animation) end)(erlang:get({This, animation}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68180) -> (erlang:get({Target_N68180, '$class'})):put(Target_N68180, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get(allbinary_java:static_key('LazyImageRotationAnimation', 'SET_REAL_ANIMATION')), E) end)(erlang:get({This, logUtil}))
        end.

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        (fun(Target_N68299) -> (erlang:get({Target_N68299, '$class'})):setScale(Target_N68299, ScaleX, ScaleY) end)(erlang:get({This, animation}));
setScale(This, Argument1, Argument2) ->
    'RotationAnimation':setScale(This, Argument1, Argument2).

getAnimationBehavior(This) ->
        (fun(Target_N68424) -> (erlang:get({Target_N68424, '$class'})):getAnimationBehavior(Target_N68424) end)(erlang:get({This, animation})).

% throws Exception
set(This, Gl) ->
        (fun(Target_N68488) -> (erlang:get({Target_N68488, '$class'})):set(Target_N68488, Gl) end)(erlang:get({This, animation})).

setAlpha(This, Alpha) when is_integer(Alpha) ->
        (fun(Target_N68596) -> (erlang:get({Target_N68596, '$class'})):setAlpha(Target_N68596, Alpha) end)(erlang:get({This, animation}));
setAlpha(This, Argument1) ->
    'RotationAnimation':setAlpha(This, Argument1).

setDx(This, Dx) when is_integer(Dx) ->
        (fun(Target_N68689) -> (erlang:get({Target_N68689, '$class'})):setDx(Target_N68689, Dx) end)(erlang:get({This, animation}));
setDx(This, Argument1) ->
    'RotationAnimation':setDx(This, Argument1).

setDy(This, Dy) when is_integer(Dy) ->
        (fun(Target_N68782) -> (erlang:get({Target_N68782, '$class'})):setDy(Target_N68782, Dy) end)(erlang:get({This, animation}));
setDy(This, Argument1) ->
    'RotationAnimation':setDy(This, Argument1).

setMaxScale(This, MaxScaleX, MaxScaleY) when is_number(MaxScaleX), is_number(MaxScaleY) ->
        (fun(Target_N68875) -> (erlang:get({Target_N68875, '$class'})):setMaxScale(Target_N68875, MaxScaleX, MaxScaleY) end)(erlang:get({This, animation}));
setMaxScale(This, Argument1, Argument2) ->
    'RotationAnimation':setMaxScale(This, Argument1, Argument2).

nextRotation(This) ->
        RotationAnimation = (erlang:get({This, animation})),
        (erlang:get({RotationAnimation, '$class'})):nextRotation(RotationAnimation).

previousRotation(This) ->
        RotationAnimation = (erlang:get({This, animation})),
        (erlang:get({RotationAnimation, '$class'})):previousRotation(RotationAnimation).

nextRotationX(This) ->
        RotationAnimation = (erlang:get({This, animation})),
        (erlang:get({RotationAnimation, '$class'})):nextRotationX(RotationAnimation).

previousRotationX(This) ->
        RotationAnimation = (erlang:get({This, animation})),
        (erlang:get({RotationAnimation, '$class'})):previousRotationX(RotationAnimation).

nextRotationZ(This) ->
        RotationAnimation = (erlang:get({This, animation})),
        (erlang:get({RotationAnimation, '$class'})):nextRotationZ(RotationAnimation).

previousRotationZ(This) ->
        RotationAnimation = (erlang:get({This, animation})),
        (erlang:get({RotationAnimation, '$class'})):previousRotationZ(RotationAnimation).

changeBasicColor(This, BasicColor) ->
        (fun(Target_N69698) -> (erlang:get({Target_N69698, '$class'})):changeBasicColor(Target_N69698, BasicColor) end)(erlang:get({This, animation})).

getBasicColorP(This) ->
        (fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):getBasicColorP(Target_N69795) end)(erlang:get({This, animation})).

getChangeBasicColor(This) ->
        (fun(Target_N69859) -> (erlang:get({Target_N69859, '$class'})):getChangeBasicColor(Target_N69859) end)(erlang:get({This, animation})).

getChangeColor(This) ->
        (fun(Target_N69923) -> (erlang:get({Target_N69923, '$class'})):getChangeColor(Target_N69923) end)(erlang:get({This, animation})).

getColor(This) ->
        (fun(Target_N69983) -> (erlang:get({Target_N69983, '$class'})):getColor(Target_N69983) end)(erlang:get({This, animation})).

getDx(This) ->
        (fun(Target_N70043) -> (erlang:get({Target_N70043, '$class'})):getDx(Target_N70043) end)(erlang:get({This, animation})).

getDy(This) ->
        (fun(Target_N70103) -> (erlang:get({Target_N70103, '$class'})):getDy(Target_N70103) end)(erlang:get({This, animation})).

isThreed(This) ->
        (fun(Target_N70163) -> (erlang:get({Target_N70163, '$class'})):isThreed(Target_N70163) end)(erlang:get({This, animation})).

% throws Exception
nextFrame(This) ->
        (fun(Target_N70223) -> (erlang:get({Target_N70223, '$class'})):nextFrame(Target_N70223) end)(erlang:get({This, animation})).

reset(This) ->
        (fun(Target_N70293) -> (erlang:get({Target_N70293, '$class'})):reset(Target_N70293) end)(erlang:get({This, animation})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N70352) -> (erlang:get({Target_N70352, '$class'})):setFrame(Target_N70352, Index) end)(erlang:get({This, animation}));
setFrame(This, Argument1) ->
    'RotationAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N70445) -> (erlang:get({Target_N70445, '$class'})):getFrame(Target_N70445) end)(erlang:get({This, animation})).

% throws Exception
getAnimationSize(This) ->
        (fun(Target_N70505) -> (erlang:get({Target_N70505, '$class'})):getAnimationSize(Target_N70505) end)(erlang:get({This, animation})).

getSize(This) ->
        (fun(Target_N70576) -> (erlang:get({Target_N70576, '$class'})):getSize(Target_N70576) end)(erlang:get({This, animation})).

previousFrame(This) ->
        (fun(Target_N70636) -> (erlang:get({Target_N70636, '$class'})):previousFrame(Target_N70636) end)(erlang:get({This, animation})).

isLastFrame(This) ->
        (fun(Target_N70695) -> (erlang:get({Target_N70695, '$class'})):isLastFrame(Target_N70695) end)(erlang:get({This, animation})).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        (fun(Target_N70755) -> (erlang:get({Target_N70755, '$class'})):setSequence(Target_N70755, Sequence) end)(erlang:get({This, animation}));
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        (fun(Target_N70853) -> (erlang:get({Target_N70853, '$class'})):getSequence(Target_N70853) end)(erlang:get({This, animation})).

getWidth(This) ->
        (fun(Target_N70918) -> (erlang:get({Target_N70918, '$class'})):getWidth(Target_N70918) end)(erlang:get({This, animation})).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try
            (fun(Target_N70986) -> (erlang:get({Target_N70986, '$class'})):paintXY(Target_N70986, Graphics, X, Y) end)(erlang:get({This, animation}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71048) -> (erlang:get({Target_N71048, '$class'})):put(Target_N71048, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        try
            (fun(Target_N71256) -> (erlang:get({Target_N71256, '$class'})):paintThreedXYZ(Target_N71256, Graphics, X, Y, Z) end)(erlang:get({This, animation}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71326) -> (erlang:get({Target_N71326, '$class'})):put(Target_N71326, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'RotationAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        Image = (fun(Target_N71611) -> (erlang:get({Target_N71611, '$class'})):getImage(Target_N71611) end)(erlang:get({This, animationInterfaceFactoryInterface})),
        (fun(Target_N71650) -> (erlang:get({Target_N71650, '$class'})):toString(Target_N71650) end)((fun(Target_N71657) -> (erlang:get({Target_N71657, '$class'})):appendint(Target_N71657, trunc((erlang:get({Image, '$class'})):getHeight(Image))) end)((fun(Target_N71664) -> (erlang:get({Target_N71664, '$class'})):append(Target_N71664, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N71671) -> (erlang:get({Target_N71671, '$class'})):appendint(Target_N71671, trunc((erlang:get({Image, '$class'})):getWidth(Image))) end)((fun(Target_N71678) -> (erlang:get({Target_N71678, '$class'})):append(Target_N71678, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N71685) -> (erlang:get({Target_N71685, '$class'})):append(Target_N71685, (erlang:get({Image, '$class'})):getName(Image)) end)((fun(Target_N71692) -> (erlang:get({Target_N71692, '$class'})):append(Target_N71692, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N71699) -> (erlang:get({Target_N71699, '$class'})):append(Target_N71699, 'RotationAnimation':toString(This)) end)('StringMaker':new())))))))).

