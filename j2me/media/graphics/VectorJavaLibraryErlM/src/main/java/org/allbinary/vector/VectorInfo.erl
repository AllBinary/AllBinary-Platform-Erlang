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
% package org.allbinary.vector

-module('VectorInfo').
-allbinary_package('org.allbinary.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, points, undefined),
    allbinary_java:init_field(This, totalFrames, 0),
    ok.


new(Width, Height, Points, TotalFrames) when is_integer(Width), is_integer(Height), (is_tuple(Points) orelse Points =:= undefined), is_integer(TotalFrames) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, Points, TotalFrames),
    This.

'$init'(This, Width, Height, Points, TotalFrames) when is_integer(Width), is_integer(Height), (is_tuple(Points) orelse Points =:= undefined), is_integer(TotalFrames) ->
    init_fields(This),
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height),
        erlang:put({This, points}, Points),
        erlang:put({This, totalFrames}, TotalFrames).

getWidth(This) ->
        erlang:get({This, width}).

setWidth(This, Width) when is_integer(Width) ->
        erlang:put({This, width}, Width).

getHeight(This) ->
        erlang:get({This, height}).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, height}, Height).

getPoints(This) ->
        erlang:get({This, points}).

setPoints(This, Points) when (is_tuple(Points) orelse Points =:= undefined) ->
        erlang:put({This, points}, Points).

getTotalFrames(This) ->
        erlang:get({This, totalFrames}).

setTotalFrames(This, TotalFrames) when is_integer(TotalFrames) ->
        erlang:put({This, totalFrames}, TotalFrames).

