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
% package org.allbinary.animation
% import org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.game.resource.FeaturedResourceFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('FeaturedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['FeaturedResourceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('FeaturedResourceFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'INSTANCE'}, 'FeaturedAnimationInterfaceFactoryInterfaceFactory':new()),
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
    'FeaturedResourceFactory':'$init'(This),
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('FeaturedAnimationInterfaceFactoryInterfaceFactory', 'INSTANCE')).

% throws Exception
getRectangle(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        (erlang:get({This, '$class'})):getRectangleXY(This, Resource, 0, 0);
getRectangle(This, Argument1) ->
    'FeaturedResourceFactory':getRectangle(This, Argument1).

% throws Exception
getRectangleXY(This, Resource, X, Y) when (is_list(Resource) orelse Resource =:= undefined), is_integer(X), is_integer(Y) ->
        try
        PointFactory = 'PointFactory':getInstance(),
        List = (erlang:get({This, '$class'})):getList(This),
        Scale = (fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):intValue(Target_N66229) end)((fun(Target_N66236) -> (erlang:get({Target_N66236, '$class'})):getValue(Target_N66236) end)(erlang:get({'GameConfigurationCentral':getInstance(), 'SCALE'}))),
        Size = (fun(Target_N66299) -> (erlang:get({Target_N66299, '$class'})):size(Target_N66299) end)((erlang:get({This, '$class'})):getList(This)),
        lists:foreach(fun(Index) ->
            FeatureInterface = array:get(Index, erlang:get({List, objectArray})),
            case (erlang:get({FeatureInterface, '$class'})):isFeature(FeatureInterface) of
                true ->
                Rectangle = (erlang:get({FeatureInterface, '$class'})):getRectangle(FeatureInterface, Resource),
                case (Rectangle =/= erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))) of
                    true ->
                    throw({'$return', 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, X, Y), (((((erlang:get({Rectangle, '$class'})):getWidth(Rectangle) * Scale)) bsr 1)), (((((erlang:get({Rectangle, '$class'})):getHeight(Rectangle) * Scale)) bsr 1)))});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', (fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):toString(Target_N66770) end)((fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):append(Target_N66777, Resource) end)((fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):append(Target_N66784, "No rectangle available for current feature selection or Resource: ") end)('StringMaker':new())))})
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getRectangleXY(This, Argument1, Argument2, Argument3) ->
    'FeaturedResourceFactory':getRectangleXY(This, Argument1, Argument2, Argument3).

% throws Exception
getProcedural(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        (erlang:get({This, '$class'})):getBasicAnimationInterfaceFactoryInstance(This, Resource);
getProcedural(This, Argument1) ->
    'FeaturedResourceFactory':getProcedural(This, Argument1).

% throws Exception
get(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        (erlang:get({This, '$class'})):getBasicAnimationInterfaceFactoryInstance(This, Resource);
get(This, Argument1) ->
    'FeaturedResourceFactory':get(This, Argument1).

% throws Exception
getBasicAnimationInterfaceFactoryInstance(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        List = (erlang:get({This, '$class'})):getList(This),
        ResourceTypeAvailableList = 'BasicArrayListD':new(),
        Size = (fun(Target_N67240) -> (erlang:get({Target_N67240, '$class'})):size(Target_N67240) end)((erlang:get({This, '$class'})):getList(This)),
        erlang:put({local, ?MODULE, 'N67130', featureInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67130', animationInterfaceFactoryInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67130', featureInterface}, array:get(Index, erlang:get({List, objectArray}))),
            case (fun(Target_N67393) -> (erlang:get({Target_N67393, '$class'})):isFeature(Target_N67393) end)(erlang:get({local, ?MODULE, 'N67130', featureInterface})) of
                true ->
                (erlang:get({ResourceTypeAvailableList, '$class'})):add(ResourceTypeAvailableList, erlang:get({local, ?MODULE, 'N67130', featureInterface})),
                erlang:put({local, ?MODULE, 'N67130', animationInterfaceFactoryInterface}, (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N67460, Resource) end)(erlang:get({local, ?MODULE, 'N67130', featureInterface}))),
                case (erlang:get({local, ?MODULE, 'N67130', animationInterfaceFactoryInterface}) =/= erlang:get(allbinary_java:static_key('NullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY'))) of
                    true ->
                    throw({'$return', erlang:get({local, ?MODULE, 'N67130', animationInterfaceFactoryInterface})});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        case ((erlang:get({ResourceTypeAvailableList, '$class'})):size(ResourceTypeAvailableList) > 0) of
            true ->
            NO_ANIMATION_AVAILABLE_FROM = "No animation available from: ",
            FOR_FACTORIES = " factories: ",
            FOR_RESOURCE = " for Resource: ",
            HAS_KEY = " has: ",
            RESOURCES_LABEL = " resources ",
            erlang:put({local, ?MODULE, 'N67130', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N68348) -> (erlang:get({Target_N68348, '$class'})):append(Target_N68348, NO_ANIMATION_AVAILABLE_FROM) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            (fun(Target_N68379) -> (erlang:get({Target_N68379, '$class'})):appendint(Target_N68379, (erlang:get({ResourceTypeAvailableList, '$class'})):size(ResourceTypeAvailableList)) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            (fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):append(Target_N68418, erlang:get({'CommonSeps':getInstance(), 'FORWARD_SLASH'})) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            (fun(Target_N68465) -> (erlang:get({Target_N68465, '$class'})):appendint(Target_N68465, Size) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            (fun(Target_N68496) -> (erlang:get({Target_N68496, '$class'})):append(Target_N68496, FOR_FACTORIES) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            Size2 = (erlang:get({ResourceTypeAvailableList, '$class'})):size(ResourceTypeAvailableList),
            lists:foreach(fun(Index) ->
                (fun(Target_N68581) -> (erlang:get({Target_N68581, '$class'})):append(Target_N68581, (fun(Target_N68598) -> (erlang:get({Target_N68598, '$class'})):toString(Target_N68598) end)((erlang:get({ResourceTypeAvailableList, '$class'})):get(ResourceTypeAvailableList, Index))) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
                (fun(Target_N68639) -> (erlang:get({Target_N68639, '$class'})):append(Target_N68639, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer}))
            end, lists:seq(0, Size2 - 1)),
            (fun(Target_N68752) -> (erlang:get({Target_N68752, '$class'})):append(Target_N68752, FOR_RESOURCE) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            (fun(Target_N68783) -> (erlang:get({Target_N68783, '$class'})):append(Target_N68783, Resource) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            lists:foreach(fun(Index) ->
                (fun(Target_N68822) -> (erlang:get({Target_N68822, '$class'})):append(Target_N68822, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
                erlang:put({local, ?MODULE, 'N67130', featureInterface}, array:get(Index, erlang:get({List, objectArray}))),
                case (fun(Target_N68926) -> (erlang:get({Target_N68926, '$class'})):isFeature(Target_N68926) end)(erlang:get({local, ?MODULE, 'N67130', featureInterface})) of
                    true ->
                    (fun(Target_N68950) -> (erlang:get({Target_N68950, '$class'})):append(Target_N68950, (fun(Target_N68967) -> (erlang:get({Target_N68967, '$class'})):toString(Target_N68967, erlang:get({local, ?MODULE, 'N67130', featureInterface})) end)('StringUtil':getInstance())) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
                    (fun(Target_N69008) -> (erlang:get({Target_N69008, '$class'})):append(Target_N69008, HAS_KEY) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
                    (fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):appendint(Target_N69039, (fun(Target_N69056) -> (erlang:get({Target_N69056, '$class'})):size(Target_N69056) end)((fun(Target_N69063) -> (erlang:get({Target_N69063, '$class'})):getHashtable(Target_N69063) end)(erlang:get({local, ?MODULE, 'N67130', featureInterface})))) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
                    (fun(Target_N69086) -> (erlang:get({Target_N69086, '$class'})):append(Target_N69086, RESOURCES_LABEL) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            erlang:error({'Exception', (fun(Target_N69199) -> (erlang:get({Target_N69199, '$class'})):toString(Target_N69199) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer}))});
            false ->
            erlang:put({local, ?MODULE, 'N67130', stringBuffer}, 'StringMaker':new()),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67130', featureInterface}, array:get(Index, erlang:get({List, objectArray}))),
                (fun(Target_N67757) -> (erlang:get({Target_N67757, '$class'})):append(Target_N67757, (fun(Target_N67774) -> (erlang:get({Target_N67774, '$class'})):toString(Target_N67774) end)(erlang:get({local, ?MODULE, 'N67130', featureInterface}))) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
                (fun(Target_N67796) -> (erlang:get({Target_N67796, '$class'})):append(Target_N67796, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer}))
            end, lists:seq(0, Size - 1)),
            Result = (fun(Target_N67924) -> (erlang:get({Target_N67924, '$class'})):toString(Target_N67924) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            (fun(Target_N67959) -> (erlang:get({Target_N67959, '$class'})):delete(Target_N67959, 0, (fun(Target_N67980) -> (erlang:get({Target_N67980, '$class'})):length(Target_N67980) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer}))) end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer})),
            erlang:error({'Exception', (fun(Target_N68015) -> (erlang:get({Target_N68015, '$class'})):toString(Target_N68015) end)((fun(Target_N68022) -> (erlang:get({Target_N68022, '$class'})):append(Target_N68022, Result) end)((fun(Target_N68029) -> (erlang:get({Target_N68029, '$class'})):append(Target_N68029, " Resource Factories Available: ") end)((fun(Target_N68036) -> (erlang:get({Target_N68036, '$class'})):append(Target_N68036, Resource) end)((fun(Target_N68043) -> (erlang:get({Target_N68043, '$class'})):append(Target_N68043, "No feature resource type available for Resource: ") end)(erlang:get({local, ?MODULE, 'N67130', stringBuffer}))))))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getBasicAnimationInterfaceFactoryInstance(This, Argument1) ->
    'FeaturedResourceFactory':getBasicAnimationInterfaceFactoryInstance(This, Argument1).

