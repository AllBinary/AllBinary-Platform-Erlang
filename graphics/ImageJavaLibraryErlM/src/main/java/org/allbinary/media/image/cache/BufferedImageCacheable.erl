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
% package org.allbinary.media.image.cache
% import java.awt.image.BufferedImage
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.CacheableInterface

-module('BufferedImageCacheable').
-allbinary_package('org.allbinary.media.image.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheableInterface
-allbinary_implements(['CacheableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, key, undefined),
    allbinary_java:init_field(This, bufferedImage, undefined),
    ok.


new(Key) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Key),
    This.

'$init'(This, Key) ->
    init_fields(This),
        erlang:put({This, key}, Key),
        (erlang:get({This, '$class'})):setBufferedImage(This, 'BufferedImage':new((erlang:get({Key, '$class'})):getWidth(Key), (erlang:get({Key, '$class'})):getHeight(Key), (erlang:get({Key, '$class'})):getType(Key))).

getKey(This) ->
        erlang:get({This, key}).

getBufferedImage(This) ->
        erlang:get({This, bufferedImage}).

setBufferedImage(This, BufferedImage) ->
        erlang:put({This, bufferedImage}, BufferedImage).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):toString(Target_N66199) end)((erlang:get({This, '$class'})):getKey(This))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

