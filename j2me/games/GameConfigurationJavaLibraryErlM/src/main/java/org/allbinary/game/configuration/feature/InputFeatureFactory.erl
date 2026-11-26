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

-module('InputFeatureFactory').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InputFeatureFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'REMOVE_DUPLICATE_KEY_PRESSES'}, 'InputFeature':new("Remove Duplicate Key Presses")),
    erlang:put({This, 'INPUT_MAPPING'}, 'InputFeature':new("Input Mapping")),
    erlang:put({This, 'MULTI_KEY_PRESS'}, 'InputFeature':new("Multi Key Press")),
    erlang:put({This, 'SINGLE_KEY_REPEAT_PRESS'}, 'InputFeature':new("Single Key Repeat Press")),
    erlang:put({This, 'SINGLE_KEY_PRESS'}, 'InputFeature':new("Single Key Press")),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('InputFeatureFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isSingleKeyProcessing(This) ->
        try
        Features = 'Features':getInstance(),
        case ((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({This, 'SINGLE_KEY_REPEAT_PRESS'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({This, 'SINGLE_KEY_PRESS'}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

