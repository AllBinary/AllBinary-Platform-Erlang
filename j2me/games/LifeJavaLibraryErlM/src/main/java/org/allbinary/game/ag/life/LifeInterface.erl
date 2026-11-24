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
% package org.allbinary.game.ag.life

-module('LifeInterface').
-allbinary_package('org.allbinary.game.ag.life').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


get(This) ->
    erlang:error({abstract_method, get}).

set(This, Lives) when is_integer(Lives) ->
    erlang:error({abstract_method, set}).

reset(This) ->
    erlang:error({abstract_method, reset}).

add(This, Lives) when is_integer(Lives) ->
    erlang:error({abstract_method, add}).

deaths(This, Lives) when is_integer(Lives) ->
    erlang:error({abstract_method, deaths}).

getMaxlives(This) ->
    erlang:error({abstract_method, getMaxlives}).

isAlive(This) ->
    erlang:error({abstract_method, isAlive}).

