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
% package org.allbinary.media.image
% import android.graphics.Paint
% import android.graphics.PorterDuff
% import android.graphics.PorterDuffColorFilter
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.color.BasicColor

-module('ImageModifierUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, paint}, 'Paint':new(erlang:get(allbinary_java:static_key('Paint', 'ANTI_ALIAS_FLAG')))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstanceOrCreate() ->
        'ImageModifierUtil':new().

setColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        (fun(Target_N65837) -> (erlang:get({Target_N65837, '$class'})):setColorFilter(Target_N65837, 'PorterDuffColorFilter':new((erlang:get({BasicColor, '$class'})):intValue(BasicColor), erlang:get({erlang:get(allbinary_java:static_key('PorterDuff', 'Mode')), 'SRC_IN'}))) end)(erlang:get({This, paint})).

changeColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        (fun(Target_N66044) -> (erlang:get({Target_N66044, '$class'})):setColorFilter(Target_N66044, 'PorterDuffColorFilter':new((erlang:get({BasicColor, '$class'})):intValue(BasicColor), erlang:get({erlang:get(allbinary_java:static_key('PorterDuff', 'Mode')), 'SRC_IN'}))) end)(erlang:get({This, paint})).

setAlpha(This, OriginalImage, Image, ImageIndex, AlphaInt) when is_integer(ImageIndex), is_integer(AlphaInt) ->
        case (AlphaInt =/= (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):getAlpha(Target_N66259) end)(erlang:get({This, paint}))) of
            true ->
            (fun(Target_N66287) -> (erlang:get({Target_N66287, '$class'})):setAlpha(Target_N66287, AlphaInt) end)(erlang:get({This, paint}));
            false -> ok
        end.

getImageArray(This, OriginalImageArray) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined) ->
        OriginalImageArray.

handleImage(This, ImageArray, Index, Image) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
        ok.

reset(This) ->
        ok.

