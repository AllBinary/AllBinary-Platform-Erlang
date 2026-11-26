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
% package org.allbinary.game.init
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.event.GameInitializedEvent
% import org.allbinary.game.configuration.event.GameInitializedEventHandler
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('GameInitializationUtil').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameInitializationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EVENT'}, 'GameInitializedEvent':new(This)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
initDemo(This, AbeClientInformation, Canvas, GameInitializationInterfaceFactoryInterface) ->
        MainFeatureFactory = 'MainFeatureFactory':getInstance(),
        case (fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):isChangedFeature(Target_N66021, erlang:get({MainFeatureFactory, 'STATIC'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            GameInitializationInterface = (erlang:get({GameInitializationInterfaceFactoryInterface, '$class'})):getInstance(GameInitializationInterfaceFactoryInterface),
            Features = 'Features':getInstance(),
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({MainFeatureFactory, 'LOAD_ALL'})) of
                true ->
                (erlang:get({This, '$class'})):initGame(This, AbeClientInformation, Canvas, GameInitializationInterfaceFactoryInterface);
                false ->
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({MainFeatureFactory, 'LOAD_ONDEMAND'})) of
                true ->
                ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
                (erlang:get({GameInitializationInterface, '$class'})):init(GameInitializationInterface, AbeClientInformation, (erlang:get({Canvas, '$class'})):getCustomCommandListener(Canvas), (fun(Target_N66353) -> (erlang:get({Target_N66353, '$class'})):getLevel(Target_N66353) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_EARLY'}))),
                (fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):setResourceLoadingLevel(Target_N66383, erlang:get({ResourceLoadingLevelFactory, 'LOAD_EARLY'})) end)(erlang:get({This, 'EVENT'}));
                false ->
                erlang:error({'Exception', "No Loading Feature Available"})
            end
            end,
            (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):fireEvent(Target_N66482, erlang:get({This, 'EVENT'})) end)('GameInitializedEventHandler':getInstance());
            false -> ok
        end.

% throws Exception
initGame(This, AbeClientInformation, Canvas, GameInitializationInterfaceFactoryInterface) ->
        case (fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):isChangedFeature(Target_N66642, erlang:get({'MainFeatureFactory':getInstance(), 'STATIC'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            GameInitializationInterface = (erlang:get({GameInitializationInterfaceFactoryInterface, '$class'})):getInstance(GameInitializationInterfaceFactoryInterface),
            ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
            (erlang:get({GameInitializationInterface, '$class'})):init(GameInitializationInterface, AbeClientInformation, (erlang:get({Canvas, '$class'})):getCustomCommandListener(Canvas), (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):getLevel(Target_N66828) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_ALL'}))),
            (fun(Target_N66858) -> (erlang:get({Target_N66858, '$class'})):setResourceLoadingLevel(Target_N66858, erlang:get({ResourceLoadingLevelFactory, 'LOAD_ALL'})) end)(erlang:get({This, 'EVENT'})),
            (fun(Target_N66900) -> (erlang:get({Target_N66900, '$class'})):fireEvent(Target_N66900, erlang:get({This, 'EVENT'})) end)('GameInitializedEventHandler':getInstance()),
            (fun(Target_N66942) -> (erlang:get({Target_N66942, '$class'})):remove(Target_N66942, erlang:get({'MainFeatureFactory':getInstance(), 'STATIC'})) end)('ChangedGameFeatureListener':getInstance());
            false -> ok
        end.

getInstance() ->
        erlang:get(allbinary_java:static_key('GameInitializationUtil', instance)).

