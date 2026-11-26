% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.unit
% import org.allbinary.game.layer.resources.BasicGameResources
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory

-module('DecalAnimationInterfaceFactory').
-allbinary_package('org.allbinary.game.layer.unit').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DecalAnimationInterfaceFactory':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('DecalAnimationInterfaceFactory', instance)).

% throws Exception
getAnimationFactory(This, BasicGameResources, BasicColor) ->
        erlang:put({local, ?MODULE, 'N65862', animationInterfaceFactoryInterface}, undefined),
        case (BasicColor =:= erlang:get({'BasicColorFactory':getInstance(), 'RED'})) of
            true ->
            erlang:put({local, ?MODULE, 'N65862', animationInterfaceFactoryInterface}, (fun(Target_N65997) -> (erlang:get({Target_N65997, '$class'})):get(Target_N65997, erlang:get({BasicGameResources, 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()));
            false ->
            erlang:put({local, ?MODULE, 'N65862', animationInterfaceFactoryInterface}, 'NullRotationAnimationFactory':getFactoryInstance())
        end,
        erlang:get({local, ?MODULE, 'N65862', animationInterfaceFactoryInterface}).

