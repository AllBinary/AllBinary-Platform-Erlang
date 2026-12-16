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
% package org.allbinary.animation.text
% import javax.microedition.lcdui.MidpFont
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.ScaleProperties

-module('CustomTextAnimationFactory').
-allbinary_package('org.allbinary.animation.text').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, 'animationBehaviorFactory_pCustomTextAnimationFactory', undefined),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'})),
    allbinary_java:init_field(This, 'text_pCustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, 'initScaleHeight_pCustomTextAnimationFactory', 0),
    erlang:put({This, dx}, 0),
    erlang:put({This, dy}, 0),
    allbinary_java:init_field(This, font, undefined),
    allbinary_java:init_field(This, scaleProperties, undefined),
    ok.


createDXY(Text, FontSize, Dx, Dy, AnimationBehaviorFactory) when (is_list(Text) orelse Text =:= undefined), is_integer(FontSize), is_integer(Dx), is_integer(Dy) ->
        CustomTextAnimationFactory = 'CustomTextAnimationFactory':new(Text, FontSize, AnimationBehaviorFactory),
        erlang:put({CustomTextAnimationFactory, dx}, Dx),
        erlang:put({CustomTextAnimationFactory, dy}, Dy),
        CustomTextAnimationFactory.

new(Text, FontSize, AnimationBehaviorFactory) when (is_list(Text) orelse Text =:= undefined), is_integer(FontSize) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Text, FontSize, AnimationBehaviorFactory),
    This.

'$init'(This, Text, FontSize, AnimationBehaviorFactory) when (is_list(Text) orelse Text =:= undefined), is_integer(FontSize) ->
    init_fields(This),
        erlang:put({This, scaleProperties}, 'ScaleProperties':new()),
        erlang:put({This, 'text_pCustomTextAnimationFactory'}, Text),
        erlang:put({erlang:get({This, scaleProperties}), scaleHeight}, (FontSize - ((FontSize div 4)))),
        erlang:put({This, 'initScaleHeight_pCustomTextAnimationFactory'}, erlang:get({erlang:get({This, scaleProperties}), scaleHeight})),
        erlang:put({This, 'animationBehaviorFactory_pCustomTextAnimationFactory'}, AnimationBehaviorFactory),
        erlang:put({This, font}, 'MidpFont':getFont(erlang:get(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), erlang:get({This, 'initScaleHeight_pCustomTextAnimationFactory'}))).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        erlang:put({local, ?MODULE, 'N66805', customTextAnimation}, undefined),
        case ((erlang:get({This, dx}) =/= 0) orelse (erlang:get({This, dy}) =/= 0)) of
            true ->
            erlang:put({local, ?MODULE, 'N66805', customTextAnimation}, 'AdjustCustomTextAnimation':new(erlang:get({This, 'text_pCustomTextAnimationFactory'}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight}), erlang:get({This, dx}), erlang:get({This, dy}), (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):getOrCreateInstance(Target_N67061) end)(erlang:get({This, 'animationBehaviorFactory_pCustomTextAnimationFactory'}))));
            false ->
            erlang:put({local, ?MODULE, 'N66805', customTextAnimation}, 'CustomTextAnimation':new(erlang:get({This, 'text_pCustomTextAnimationFactory'}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight}), (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):getOrCreateInstance(Target_N66951) end)(erlang:get({This, 'animationBehaviorFactory_pCustomTextAnimationFactory'}))))
        end,
        (fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):setBasicColorP(Target_N67090, erlang:get({This, basicColor})) end)(erlang:get({local, ?MODULE, 'N66805', customTextAnimation})),
        erlang:get({local, ?MODULE, 'N66805', customTextAnimation}).

setInitialScale(This, ScaleProperties) ->
        ok.

getWidth(This) ->
        (fun(Target_N67270) -> (erlang:get({Target_N67270, '$class'})):stringWidth(Target_N67270, erlang:get({This, 'text_pCustomTextAnimationFactory'})) end)(erlang:get({This, font})).

getHeight(This) ->
        (fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):getHeight(Target_N67337) end)(erlang:get({This, font})).

