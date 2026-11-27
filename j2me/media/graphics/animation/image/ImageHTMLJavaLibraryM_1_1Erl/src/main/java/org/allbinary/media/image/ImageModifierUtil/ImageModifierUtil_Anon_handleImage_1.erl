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
% import playn.core.Canvas
% import playn.core.CanvasImage
% import playn.core.util.Callback
% import org.allbinary.media.image.ImageModifierUtil

-module('ImageModifierUtil_Anon_handleImage_1').
-allbinary_package('org.allbinary.media.image.ImageModifierUtil').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Callback']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Callback', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, imageArray, undefined),
    allbinary_java:init_field(This, index, 0),
    allbinary_java:init_field(This, image3, undefined),
    allbinary_java:init_field(This, jouter, undefined),
    ok.


new(Image, ImageArray, Index, Image3, Jouter) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, ImageArray, Index, Image3, Jouter),
    This.

'$init'(This, Image, ImageArray, Index, Image3, Jouter) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
        'Callback':'$init'(This),
        init_fields(This),
        erlang:put({This, image}, Image),
        erlang:put({This, imageArray}, ImageArray),
        erlang:put({This, index}, Index),
        erlang:put({This, image3}, Image3),
        erlang:put({This, jouter}, Jouter).

onSuccess(This, Resource) ->
        LogUtil = 'LogUtil':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat([erlang:get({erlang:get({erlang:get({This, jouter}), resourceCallbackStrings}), 'DONE'}), (fun(Target_N66411) -> (erlang:get({Target_N66411, '$class'})):getName(Target_N66411) end)(erlang:get({This, image}))]), This, erlang:get({erlang:get({erlang:get({This, jouter}), resourceCallbackStrings}), 'HANDLE_IMAGE'})),
        (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):copy(Target_N66456, erlang:get({This, imageArray}), erlang:get({This, index}), erlang:get({This, image}), erlang:get({This, image3})) end)(erlang:get({This, jouter})).

onFailure(This, E) ->
        LogUtil = 'LogUtil':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N66630) -> (erlang:get({Target_N66630, '$class'})):toString(Target_N66630) end)((fun(Target_N66637) -> (erlang:get({Target_N66637, '$class'})):append(Target_N66637, (fun(Target_N66718) -> (erlang:get({Target_N66718, '$class'})):getName(Target_N66718) end)(erlang:get({This, image}))) end)((fun(Target_N66644) -> (erlang:get({Target_N66644, '$class'})):append(Target_N66644, erlang:get({erlang:get({erlang:get({This, jouter}), resourceCallbackStrings}), 'ERROR'})) end)((fun(Target_N66651) -> (erlang:get({Target_N66651, '$class'})):append(Target_N66651, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({erlang:get({This, jouter}), resourceCallbackStrings}), 'HANDLE_IMAGE'})).

