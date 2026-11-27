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
% package org.allbinary.media.image.ImageModifierUtil
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.microemu.device.playn.PlaynImage
% import org.microemu.device.ResourceCallbackStrings
% import playn.core.Callback
% import playn.core.Canvas
% import playn.core.CoreImage
% import playn.core.ImageImpl
% import playn.html.HTMLPlaynUtil
% import org.allbinary.media.image.ImageModifierUtil

-module('ImageCopyCallback').
-allbinary_package('org.allbinary.media.image.ImageModifierUtil').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Callback
-allbinary_implements(['Callback']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, imageModifierUtil, undefined),
    allbinary_java:init_field(This, imageArray, undefined),
    allbinary_java:init_field(This, index, 0),
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, image3, undefined),
    ok.


new(Jouter, ImageModifierUtil, ImageArray, Index, Image, Image3) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, ImageModifierUtil, ImageArray, Index, Image, Image3),
    This.

'$init'(This, Jouter, ImageModifierUtil, ImageArray, Index, Image, Image3) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
    init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, imageModifierUtil}, ImageModifierUtil),
        erlang:put({This, imageArray}, ImageArray),
        erlang:put({This, index}, Index),
        erlang:put({This, image}, Image),
        erlang:put({This, image3}, Image3).

onSuccess(This, Resource) ->
        LogUtil = 'LogUtil':getInstance(),
        ResourceCallbackStrings = erlang:get({erlang:get({This, imageModifierUtil}), resourceCallbackStrings}),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat([erlang:get({ResourceCallbackStrings, 'DONE'}), (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):getName(Target_N66606) end)(erlang:get({This, image}))]), This, erlang:get({ResourceCallbackStrings, 'HANDLE_IMAGE'})),
        (fun(Target_N66651) -> (erlang:get({Target_N66651, '$class'})):copy(Target_N66651, erlang:get({This, imageArray}), erlang:get({This, index}), erlang:get({This, image}), erlang:get({This, image3})) end)(erlang:get({This, imageModifierUtil})).

onFailure(This, E) ->
        LogUtil = 'LogUtil':getInstance(),
        ResourceCallbackStrings = erlang:get({erlang:get({This, imageModifierUtil}), resourceCallbackStrings}),
        (erlang:get({LogUtil, '$class'})):put(LogUtil, (fun(Target_N66897) -> (erlang:get({Target_N66897, '$class'})):toString(Target_N66897) end)((fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):append(Target_N66904, (fun(Target_N66990) -> (erlang:get({Target_N66990, '$class'})):getName(Target_N66990) end)(erlang:get({This, image}))) end)((fun(Target_N66911) -> (erlang:get({Target_N66911, '$class'})):append(Target_N66911, erlang:get({ResourceCallbackStrings, 'ERROR'})) end)((fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):append(Target_N66918, erlang:get({erlang:get({erlang:get({This, imageModifierUtil}), commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new())))), This, erlang:get({ResourceCallbackStrings, 'HANDLE_IMAGE'}), E).

