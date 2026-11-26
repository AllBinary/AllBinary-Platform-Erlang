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
% package org.allbinary.graphics.color
% import java.awt.Color
% import org.allbinary.logic.util.cache.CacheableInterface

-module('ColorCacheable').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheableInterface
-allbinary_implements(['CacheableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, key, undefined),
    allbinary_java:init_field(This, color, undefined),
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
        erlang:put({This, color}, 'Color':new((erlang:get({(Key), '$class'})):intValue((Key)))).

getKey(This) ->
        erlang:get({This, key}).

getColor(This) ->
        erlang:get({This, color}).

setColor(This, Color) ->
        erlang:put({This, color}, Color).

