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
% import javax.microedition.lcdui.Image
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
        erlang:put({This, 'NULL_INDEX_ANIMATION'}, (fun(Target_N66601) -> (erlang:get({Target_N66601, '$class'})):getInstance(Target_N66601, 0) end)('NullRotationAnimationFactory':getFactoryInstance())),
        ok % Java nested type ActualRotationAnimation: move it to its own module
,
        erlang:put({This, animation}, 'ActualRotationAnimation':new(This)).

setRealAnimation(This) ->
        try
            Animation = erlang:get({This, animation}),
            (fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):setInitialScale(Target_N68031, erlang:get({This, scaleProperties})) end)(erlang:get({This, animationInterfaceFactoryInterface})),
            erlang:put({This, animation}, (fun(Target_N68086) -> (erlang:get({Target_N68086, '$class'})):getInstance(Target_N68086, erlang:get({This, instanceId})) end)(erlang:get({This, animationInterfaceFactoryInterface}))),
            (fun(Target_N68133) -> (erlang:get({Target_N68133, '$class'})):setState(Target_N68133, Animation) end)(erlang:get({This, animation}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68179) -> (erlang:get({Target_N68179, '$class'})):put(Target_N68179, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get(allbinary_java:static_key('LazyImageRotationAnimation', 'SET_REAL_ANIMATION')), E) end)(erlang:get({This, logUtil}))
        end.

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        (fun(Target_N68298) -> (erlang:get({Target_N68298, '$class'})):setScale(Target_N68298, ScaleX, ScaleY) end)(erlang:get({This, animation}));
setScale(This, Argument1, Argument2) ->
    'RotationAnimation':setScale(This, Argument1, Argument2).

getAnimationBehavior(This) ->
        (fun(Target_N68423) -> (erlang:get({Target_N68423, '$class'})):getAnimationBehavior(Target_N68423) end)(erlang:get({This, animation})).

% throws Exception
set(This, Gl) ->
        (fun(Target_N68487) -> (erlang:get({Target_N68487, '$class'})):set(Target_N68487, Gl) end)(erlang:get({This, animation})).

setAlpha(This, Alpha) when is_integer(Alpha) ->
        (fun(Target_N68595) -> (erlang:get({Target_N68595, '$class'})):setAlpha(Target_N68595, Alpha) end)(erlang:get({This, animation}));
setAlpha(This, Argument1) ->
    'RotationAnimation':setAlpha(This, Argument1).

setDx(This, Dx) when is_integer(Dx) ->
        (fun(Target_N68688) -> (erlang:get({Target_N68688, '$class'})):setDx(Target_N68688, Dx) end)(erlang:get({This, animation}));
setDx(This, Argument1) ->
    'RotationAnimation':setDx(This, Argument1).

setDy(This, Dy) when is_integer(Dy) ->
        (fun(Target_N68781) -> (erlang:get({Target_N68781, '$class'})):setDy(Target_N68781, Dy) end)(erlang:get({This, animation}));
setDy(This, Argument1) ->
    'RotationAnimation':setDy(This, Argument1).

setMaxScale(This, MaxScaleX, MaxScaleY) when is_number(MaxScaleX), is_number(MaxScaleY) ->
        (fun(Target_N68874) -> (erlang:get({Target_N68874, '$class'})):setMaxScale(Target_N68874, MaxScaleX, MaxScaleY) end)(erlang:get({This, animation}));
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
        (fun(Target_N69697) -> (erlang:get({Target_N69697, '$class'})):changeBasicColor(Target_N69697, BasicColor) end)(erlang:get({This, animation})).

getBasicColorP(This) ->
        (fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):getBasicColorP(Target_N69794) end)(erlang:get({This, animation})).

getChangeBasicColor(This) ->
        (fun(Target_N69858) -> (erlang:get({Target_N69858, '$class'})):getChangeBasicColor(Target_N69858) end)(erlang:get({This, animation})).

getChangeColor(This) ->
        (fun(Target_N69922) -> (erlang:get({Target_N69922, '$class'})):getChangeColor(Target_N69922) end)(erlang:get({This, animation})).

getColor(This) ->
        (fun(Target_N69982) -> (erlang:get({Target_N69982, '$class'})):getColor(Target_N69982) end)(erlang:get({This, animation})).

getDx(This) ->
        (fun(Target_N70042) -> (erlang:get({Target_N70042, '$class'})):getDx(Target_N70042) end)(erlang:get({This, animation})).

getDy(This) ->
        (fun(Target_N70102) -> (erlang:get({Target_N70102, '$class'})):getDy(Target_N70102) end)(erlang:get({This, animation})).

isThreed(This) ->
        (fun(Target_N70162) -> (erlang:get({Target_N70162, '$class'})):isThreed(Target_N70162) end)(erlang:get({This, animation})).

% throws Exception
nextFrame(This) ->
        (fun(Target_N70222) -> (erlang:get({Target_N70222, '$class'})):nextFrame(Target_N70222) end)(erlang:get({This, animation})).

reset(This) ->
        (fun(Target_N70292) -> (erlang:get({Target_N70292, '$class'})):reset(Target_N70292) end)(erlang:get({This, animation})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N70351) -> (erlang:get({Target_N70351, '$class'})):setFrame(Target_N70351, Index) end)(erlang:get({This, animation}));
setFrame(This, Argument1) ->
    'RotationAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N70444) -> (erlang:get({Target_N70444, '$class'})):getFrame(Target_N70444) end)(erlang:get({This, animation})).

% throws Exception
getAnimationSize(This) ->
        (fun(Target_N70504) -> (erlang:get({Target_N70504, '$class'})):getAnimationSize(Target_N70504) end)(erlang:get({This, animation})).

getSize(This) ->
        (fun(Target_N70575) -> (erlang:get({Target_N70575, '$class'})):getSize(Target_N70575) end)(erlang:get({This, animation})).

previousFrame(This) ->
        (fun(Target_N70635) -> (erlang:get({Target_N70635, '$class'})):previousFrame(Target_N70635) end)(erlang:get({This, animation})).

isLastFrame(This) ->
        (fun(Target_N70694) -> (erlang:get({Target_N70694, '$class'})):isLastFrame(Target_N70694) end)(erlang:get({This, animation})).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        (fun(Target_N70754) -> (erlang:get({Target_N70754, '$class'})):setSequence(Target_N70754, Sequence) end)(erlang:get({This, animation}));
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        (fun(Target_N70852) -> (erlang:get({Target_N70852, '$class'})):getSequence(Target_N70852) end)(erlang:get({This, animation})).

getWidth(This) ->
        (fun(Target_N70917) -> (erlang:get({Target_N70917, '$class'})):getWidth(Target_N70917) end)(erlang:get({This, animation})).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try
            (fun(Target_N70985) -> (erlang:get({Target_N70985, '$class'})):paintXY(Target_N70985, Graphics, X, Y) end)(erlang:get({This, animation}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71047) -> (erlang:get({Target_N71047, '$class'})):put(Target_N71047, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        try
            (fun(Target_N71255) -> (erlang:get({Target_N71255, '$class'})):paintThreedXYZ(Target_N71255, Graphics, X, Y, Z) end)(erlang:get({This, animation}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71325) -> (erlang:get({Target_N71325, '$class'})):put(Target_N71325, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'RotationAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        Image = (fun(Target_N71610) -> (erlang:get({Target_N71610, '$class'})):getImage(Target_N71610) end)(erlang:get({This, animationInterfaceFactoryInterface})),
        (fun(Target_N71648) -> (erlang:get({Target_N71648, '$class'})):toString(Target_N71648) end)((fun(Target_N71655) -> (erlang:get({Target_N71655, '$class'})):appendint(Target_N71655, trunc((erlang:get({Image, '$class'})):getHeight(Image))) end)((fun(Target_N71662) -> (erlang:get({Target_N71662, '$class'})):append(Target_N71662, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N71669) -> (erlang:get({Target_N71669, '$class'})):appendint(Target_N71669, trunc((erlang:get({Image, '$class'})):getWidth(Image))) end)((fun(Target_N71676) -> (erlang:get({Target_N71676, '$class'})):append(Target_N71676, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N71683) -> (erlang:get({Target_N71683, '$class'})):append(Target_N71683, (erlang:get({Image, '$class'})):getName(Image)) end)((fun(Target_N71690) -> (erlang:get({Target_N71690, '$class'})):append(Target_N71690, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N71697) -> (erlang:get({Target_N71697, '$class'})):append(Target_N71697, 'RotationAnimation':toString(This)) end)('StringMaker':new())))))))).

