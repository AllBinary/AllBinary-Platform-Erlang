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
% import javax.microedition.lcdui.TextField
% import org.allbinary.graphics.form.item.CustomTextBox
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.ScaleProperties

-module('CustomTextBoxIndexedAnimationFactory').
-allbinary_package('org.allbinary.animation.text').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, scaleProperties, undefined),
    allbinary_java:init_field(This, maxLength, 0),
    ok.


new(FontSize, MaxLength) when is_integer(FontSize), is_integer(MaxLength) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FontSize, MaxLength),
    This.

'$init'(This, FontSize, MaxLength) when is_integer(FontSize), is_integer(MaxLength) ->
    init_fields(This),
        erlang:put({This, scaleProperties}, 'ScaleProperties':new()),
        erlang:put({erlang:get({This, scaleProperties}), scaleHeight}, FontSize),
        erlang:put({This, maxLength}, MaxLength).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AbCanvas = erlang:get({AbToGBUtil, abCanvas}),
        Font = 'MidpFont':getFont(erlang:get(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})),
        CustomTextBox = 'CustomTextBox2':new((erlang:get({AbCanvas, '$class'})):getCustomCommandListener(AbCanvas), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, maxLength}), erlang:get(allbinary_java:static_key('TextField', 'ANY')), Font, (fun(Target_N66555) -> (erlang:get({Target_N66555, '$class'})):getBackgroundBasicColor(Target_N66555) end)((erlang:get({AbCanvas, '$class'})):getLayerManager(AbCanvas)), (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):getForegroundBasicColor(Target_N66579) end)((erlang:get({AbCanvas, '$class'})):getLayerManager(AbCanvas))),
        'CustomTextBoxIndexedAnimation':new(CustomTextBox).

setInitialScale(This, ScaleProperties) ->
        FontSize = erlang:get({erlang:get({This, scaleProperties}), scaleHeight}),
        erlang:put({This, scaleProperties}, ScaleProperties),
        case (erlang:get({erlang:get({This, scaleProperties}), scaleHeight}) < 6) of
            true ->
            erlang:put({erlang:get({This, scaleProperties}), scaleHeight}, FontSize);
            false -> ok
        end.

