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
% package org.allbinary.game.layer

-module('BasicLayerPlacement').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, layerType, undefined),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    ok.


new(LayerType, Width, Height) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerType, Width, Height),
    This.

'$init'(This, LayerType, Width, Height) when is_integer(Width), is_integer(Height) ->
    init_fields(This),
        erlang:put({This, layerType}, LayerType),
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height).

getWidth(This) ->
        erlang:get({This, width}).

getHeight(This) ->
        erlang:get({This, height}).

getLayerType(This) ->
        erlang:get({This, layerType}).

setLayerType(This, LayerType) ->
        erlang:put({This, layerType}, LayerType).

