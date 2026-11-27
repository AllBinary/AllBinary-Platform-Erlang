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
% package org.allbinary.media.image.io
% import java.awt.image.BufferedImage
% import javax.imageio.IIOImage
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.CacheableInterface

-module('IIOImageCacheable').
-allbinary_package('org.allbinary.media.image.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheableInterface
-allbinary_implements(['CacheableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, key, undefined),
    allbinary_java:init_field(This, iioImage, undefined),
    ok.


new(Key) when (is_list(Key) orelse Key =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Key),
    This.

'$init'(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
    init_fields(This),
        erlang:put({This, key}, Key).

getKey(This) ->
        erlang:get({This, key}).

setBufferedImage(This, BufferedImage) ->
        (erlang:get({This, '$class'})):setIioImage(This, 'IIOImage':new(BufferedImage, undefined, undefined)).

getIioImage(This) ->
        erlang:get({This, iioImage}).

setIioImage(This, IioImage) ->
        erlang:put({This, iioImage}, IioImage).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Reusable IIOImage"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

