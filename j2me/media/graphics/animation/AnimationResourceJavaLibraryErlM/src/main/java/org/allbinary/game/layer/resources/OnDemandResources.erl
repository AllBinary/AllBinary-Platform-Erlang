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
% package org.allbinary.game.layer.resources
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.LogUtil

-module('OnDemandResources').
-allbinary_package('org.allbinary.game.layer.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_ON_DEMAND_RESOURCES'}, 'OnDemandResources':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
waitFor(This) ->
        ok.

% throws Exception
init(This) ->
        ok.

% throws Exception
initAt(This, ImageCache, ResourceAnimationInterfaceFactoryInterfaceFactory, Portion, LoadingString, Index) when is_integer(Portion), (is_list(LoadingString) orelse LoadingString =:= undefined), is_integer(Index) ->
        0.

