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
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.image.AnimationFactoryImageScaleUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.ScaleProperties
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps

-module('BaseImageAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, animationFactoryImageScaleUtil}, 'AnimationFactoryImageScaleUtil':getInstance()),
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    allbinary_java:init_field(This, sequenceArray, undefined),
    allbinary_java:init_field(This, animationFactoryInitializationVisitor, undefined),
    erlang:put({This, scaleProperties}, erlang:get(allbinary_java:static_key('ScaleProperties', instance))),
    ok.


% throws Exception
createFactoryBase(Image, SequenceArray, Width, Height, AnimationBehaviorFactory) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height) ->
        'BaseImageAnimationFactory':new(Image, SequenceArray, Width, Height, 0, 0, AnimationBehaviorFactory).

new(Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory),
    This.

'$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
    init_fields(This),
        erlang:put({This, animationFactoryInitializationVisitor}, 'AnimationFactoryInitializationVisitor':new()),
        erlang:put({This, image}, Image),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), width}, Width),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), height}, Height),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory),
        erlang:put({This, sequenceArray}, SequenceArray),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, Dy).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        (fun(Target_N66813) -> (erlang:get({Target_N66813, '$class'})):getInstance(Target_N66813, InstanceId) end)('NullAnimationFactory':getFactoryInstance()).

getImage(This) ->
        erlang:get({This, image}).

getSequenceArray(This) ->
        erlang:get({This, sequenceArray}).

setInitialScale(This, ScaleProperties) ->
        erlang:put({This, scaleProperties}, ScaleProperties),
        case erlang:get({erlang:get({This, scaleProperties}), shouldScale}) of
            true ->
            erlang:put({erlang:get({This, scaleProperties}), scaleWidth}, trunc(((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}) * erlang:get({erlang:get({This, scaleProperties}), scaleX}))))),
            erlang:put({erlang:get({This, scaleProperties}), scaleHeight}, trunc(((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}) * erlang:get({erlang:get({This, scaleProperties}), scaleY})))));
            false ->
            ok
        end.

getAnimationFactoryInitializationVisitorP(This) ->
        erlang:get({This, animationFactoryInitializationVisitor}).

getScalePropertiesP(This) ->
        erlang:get({This, scaleProperties}).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        CommonLabels = 'CommonLabels':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, lists:flatten(io_lib:format("~s@~.16b", [erlang:get({This, '$class'}), erlang:phash2(This)]))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67655) -> (erlang:get({Target_N67655, '$class'})):getHeight(Target_N67655) end)(erlang:get({This, image})))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67736) -> (erlang:get({Target_N67736, '$class'})):toString(Target_N67736) end)(erlang:get({This, animationFactoryInitializationVisitor}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

