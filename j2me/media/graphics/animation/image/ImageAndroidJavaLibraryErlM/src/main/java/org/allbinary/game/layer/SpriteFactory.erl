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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil

-module('SpriteFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements SpriteFactoryInterface
-allbinary_implements(['SpriteFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'SpriteFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('SpriteFactory', instance)).

createSprite(This, Image, FrameWidth, FrameHeight) when is_integer(FrameWidth), is_integer(FrameHeight) ->
        'Sprite':new(Image, FrameWidth, FrameHeight, allbinary_java:divide((erlang:get({Image, '$class'})):getWidth(Image), FrameWidth), allbinary_java:divide((erlang:get({Image, '$class'})):getHeight(Image), FrameHeight)).

