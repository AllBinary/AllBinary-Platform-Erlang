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

-module('BufferedImageFrameCacheable').
-allbinary_package('org.allbinary.media.image.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheableInterface
-allbinary_implements(['CacheableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, frame, undefined),
    allbinary_java:init_field(This, bufferedImage, undefined),
    ok.


new(BufferedImage, Frame) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BufferedImage, Frame),
    This.

'$init'(This, BufferedImage, Frame) ->
    init_fields(This),
        erlang:put({This, frame}, Frame),
        (erlang:get({This, '$class'})):setBufferedImage(This, BufferedImage).

getKey(This) ->
        erlang:get({This, frame}).

getBufferedImage(This) ->
        erlang:get({This, bufferedImage}).

setBufferedImage(This, BufferedImage) ->
        erlang:put({This, bufferedImage}, BufferedImage).

getFrame(This) ->
        erlang:get({This, frame}).

setFrame(This, Frame) ->
        erlang:put({This, frame}, Frame).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Frame: "),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({This, '$class'})):getFrame(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

