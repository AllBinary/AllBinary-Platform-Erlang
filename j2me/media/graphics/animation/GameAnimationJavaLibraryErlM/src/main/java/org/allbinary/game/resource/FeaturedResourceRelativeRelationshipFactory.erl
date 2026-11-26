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
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.RelativeRelationship
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.relationship.RelativeLayerRelationship
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('FeaturedResourceRelativeRelationshipFactory').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['FeaturedResourceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('FeaturedResourceFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'INSTANCE'}, 'FeaturedResourceRelativeRelationshipFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'FeaturedResourceFactory':'$init'(This),
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('FeaturedResourceRelativeRelationshipFactory', 'INSTANCE')).

% throws Exception
getRelativeRelationshipList(This, Resource, Layer) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        FeatureReleaseList = (erlang:get({This, '$class'})):getList(This),
        Size = (fun(Target_N66036) -> (erlang:get({Target_N66036, '$class'})):size(Target_N66036) end)((erlang:get({This, '$class'})):getList(This)),
        lists:foreach(fun(Index) ->
            FeatureInterface = array:get(Index, erlang:get({FeatureReleaseList, objectArray})),
            case (erlang:get({FeatureInterface, '$class'})):isFeature(FeatureInterface) of
                true ->
                List = (erlang:get({FeatureInterface, '$class'})):getResourceRelativeRelationshipList(FeatureInterface, Resource),
                case (List =/= (fun(Target_N66235) -> (erlang:get({Target_N66235, '$class'})):getImmutableInstance(Target_N66235) end)(erlang:get({This, basicArrayListUtil}))) of
                    true ->
                    throw({'$return', (erlang:get({This, '$class'})):duplicate(This, List, Layer)});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', (fun(Target_N66382) -> (erlang:get({Target_N66382, '$class'})):toString(Target_N66382) end)((fun(Target_N66389) -> (erlang:get({Target_N66389, '$class'})):append(Target_N66389, Resource) end)((fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):append(Target_N66396, "Not available for current feature selection or Resource: ") end)('StringMaker':new())))})
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getRelativeRelationshipList(This, Argument1, Argument2) ->
    'FeaturedResourceFactory':getRelativeRelationshipList(This, Argument1, Argument2).

% throws Exception
duplicate(This, List, Layer) ->
        PointFactory = 'PointFactory':getInstance(),
        NewList = 'BasicArrayListD':new(),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            RelativeRelationship = array:get(Index, erlang:get({List, objectArray})),
            (erlang:get({NewList, '$class'})):add(NewList, 'RelativeLayerRelationship':new(Layer, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, (erlang:get({RelativeRelationship, '$class'})):getX(RelativeRelationship), (erlang:get({RelativeRelationship, '$class'})):getY(RelativeRelationship)), (fun(Target_N66826) -> (erlang:get({Target_N66826, '$class'})):getImmutableInstance(Target_N66826) end)('BasicArrayListUtil':getInstance())))
        end, lists:seq(0, Size - 1)),
        NewList.

