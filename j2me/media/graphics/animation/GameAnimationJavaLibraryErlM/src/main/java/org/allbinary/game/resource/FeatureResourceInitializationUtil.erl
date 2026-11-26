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
% package org.allbinary.game.resource
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('FeatureResourceInitializationUtil').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FeatureResourceInitializationUtil':new()),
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('FeatureResourceInitializationUtil', instance)).

% throws Exception
init(This, Level) when is_integer(Level) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N65883) -> (erlang:get({Target_N65883, '$class'})):putF(Target_N65883, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})),
        FeaturedResourceFactory = 'FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance(),
        (erlang:get({FeaturedResourceFactory, '$class'})):init(FeaturedResourceFactory, Level),
        (fun(Target_N66018) -> (erlang:get({Target_N66018, '$class'})):init(Target_N66018, Level) end)('FeaturedResourceRelativeRelationshipFactory':getInstance()).

