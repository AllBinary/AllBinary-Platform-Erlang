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
% package org.allbinary.media.image.comparison
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.CacheableInterface

-module('ImageComparisonResultFrameCacheable').
-allbinary_package('org.allbinary.media.image.comparison').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheableInterface
-allbinary_implements(['CacheableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, frame, undefined),
    allbinary_java:init_field(This, imageComparisonResult, undefined),
    ok.


new(ImageComparisonResult, Frame) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageComparisonResult, Frame),
    This.

'$init'(This, ImageComparisonResult, Frame) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setImageComparisonResult(This, ImageComparisonResult),
        erlang:put({This, frame}, Frame).

getKey(This) ->
        erlang:get({This, frame}).

getFrame(This) ->
        erlang:get({This, frame}).

setFrame(This, Frame) ->
        erlang:put({This, frame}, Frame).

getImageComparisonResult(This) ->
        erlang:get({This, imageComparisonResult}).

setImageComparisonResult(This, ImageComparisonResult) ->
        erlang:put({This, imageComparisonResult}, ImageComparisonResult).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Frame: "),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({This, '$class'})):getFrame(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

