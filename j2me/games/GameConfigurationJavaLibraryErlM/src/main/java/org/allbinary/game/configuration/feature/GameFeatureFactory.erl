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
% package org.allbinary.game.configuration.feature

-module('GameFeatureFactory').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameFeatureFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SOUND'}, 'GameFeature':new("Sound")),
    erlang:put({This, 'MUSIC'}, 'GameFeature':new("Music")),
    erlang:put({This, 'SCREEN_SHAKE'}, 'Feature':new("Screen Shake")),
    erlang:put({This, 'POST_IMAGE_LOADING_MODIFICATION'}, 'Feature':new("Post Image Loading Modification (Scaling, Rotation, or Other)")),
    erlang:put({This, 'HEALTH_BARS'}, 'GameFeature':new("Health Bars")),
    erlang:put({This, 'DAMAGE_FLOATERS'}, 'GameFeature':new("Damage Floaters")),
    erlang:put({This, 'GAME_INPUT_LAYER_PROCESSOR'}, 'GameFeature':new("Game Input Layer Processor")),
    erlang:put({This, 'ARTIFICIAL_INTELLEGENCE_PROCESSOR'}, 'GameFeature':new("Artificial Intelligence Layer Processor")),
    erlang:put({This, 'COLLIDABLE_INTERFACE_LAYER_PROCESSOR'}, 'GameFeature':new("Collidable Interface Layer Processor")),
    erlang:put({This, 'TICKABLE_LAYER_PROCESSOR'}, 'GameFeature':new("Tickable Layer Processor")),
    erlang:put({This, 'CHEATING'}, 'GameFeature':new("Cheating")),
    erlang:put({This, 'DROPPED_ITEMS'}, 'GameFeature':new("Drops")),
    erlang:put({This, 'DROPPED_ITEMS_FROM_DEATH'}, 'GameFeature':new("Drops from Dead")),
    erlang:put({This, 'TEST_DESTROYED_LAYER_PROCESSOR'}, 'GameFeature':new("Destroyed Layer Processor")),
    erlang:put({This, 'COLLISIONS_WITH_SOURCE'}, 'GameFeature':new("Allow Collisions With Source")),
    erlang:put({This, 'COLLISIONS_FORCED_TWO_DIMENSIONAL'}, 'GameFeature':new("Collisions Forced Two Dimensional")),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GameFeatureFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

