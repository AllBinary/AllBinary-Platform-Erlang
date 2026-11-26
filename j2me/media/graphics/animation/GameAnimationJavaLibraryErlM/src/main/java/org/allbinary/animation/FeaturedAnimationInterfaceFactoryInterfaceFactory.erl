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
% import org.allbinary.graphics.Rectangle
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
        Scale = (fun(Target_N66227) -> (erlang:get({Target_N66227, '$class'})):intValue(Target_N66227) end)((fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):getValue(Target_N66234) end)(erlang:get({'GameConfigurationCentral':getInstance(), 'SCALE'}))),
        Size = (fun(Target_N66297) -> (erlang:get({Target_N66297, '$class'})):size(Target_N66297) end)((erlang:get({This, '$class'})):getList(This)),
        lists:foreach(fun(Index) ->
            FeatureInterface = array:get(Index, erlang:get({List, objectArray})),
            case (erlang:get({FeatureInterface, '$class'})):isFeature(FeatureInterface) of
                true ->
                Rectangle = (erlang:get({FeatureInterface, '$class'})):getRectangle(FeatureInterface, Resource),
                case (Rectangle =/= erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))) of
                    true ->
                    throw({'$return', 'Rectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, X, Y), (((((erlang:get({Rectangle, '$class'})):getWidth(Rectangle) * Scale)) bsr 1)), (((((erlang:get({Rectangle, '$class'})):getHeight(Rectangle) * Scale)) bsr 1)))});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):toString(Target_N66766) end)((fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):append(Target_N66773, Resource) end)((fun(Target_N66780) -> (erlang:get({Target_N66780, '$class'})):append(Target_N66780, "No rectangle available for current feature selection or Resource: ") end)('StringMaker':new())))})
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
        Size = (fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):size(Target_N67235) end)((erlang:get({This, '$class'})):getList(This)),
        erlang:put({local, ?MODULE, 'N67125', featureInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67125', animationInterfaceFactoryInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67125', featureInterface}, array:get(Index, erlang:get({List, objectArray}))),
            case (fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):isFeature(Target_N67388) end)(erlang:get({local, ?MODULE, 'N67125', featureInterface})) of
                true ->
                (erlang:get({ResourceTypeAvailableList, '$class'})):add(ResourceTypeAvailableList, erlang:get({local, ?MODULE, 'N67125', featureInterface})),
                erlang:put({local, ?MODULE, 'N67125', animationInterfaceFactoryInterface}, (fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N67455, Resource) end)(erlang:get({local, ?MODULE, 'N67125', featureInterface}))),
                case (erlang:get({local, ?MODULE, 'N67125', animationInterfaceFactoryInterface}) =/= erlang:get(allbinary_java:static_key('NullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY'))) of
                    true ->
                    throw({'$return', erlang:get({local, ?MODULE, 'N67125', animationInterfaceFactoryInterface})});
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
            erlang:put({local, ?MODULE, 'N67125', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N68343) -> (erlang:get({Target_N68343, '$class'})):append(Target_N68343, NO_ANIMATION_AVAILABLE_FROM) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            (fun(Target_N68374) -> (erlang:get({Target_N68374, '$class'})):appendint(Target_N68374, (erlang:get({ResourceTypeAvailableList, '$class'})):size(ResourceTypeAvailableList)) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            (fun(Target_N68413) -> (erlang:get({Target_N68413, '$class'})):append(Target_N68413, erlang:get({'CommonSeps':getInstance(), 'FORWARD_SLASH'})) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            (fun(Target_N68460) -> (erlang:get({Target_N68460, '$class'})):appendint(Target_N68460, Size) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            (fun(Target_N68491) -> (erlang:get({Target_N68491, '$class'})):append(Target_N68491, FOR_FACTORIES) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            Size2 = (erlang:get({ResourceTypeAvailableList, '$class'})):size(ResourceTypeAvailableList),
            lists:foreach(fun(Index) ->
                (fun(Target_N68576) -> (erlang:get({Target_N68576, '$class'})):append(Target_N68576, (fun(Target_N68593) -> (erlang:get({Target_N68593, '$class'})):toString(Target_N68593) end)((erlang:get({ResourceTypeAvailableList, '$class'})):get(ResourceTypeAvailableList, Index))) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
                (fun(Target_N68634) -> (erlang:get({Target_N68634, '$class'})):append(Target_N68634, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer}))
            end, lists:seq(0, Size2 - 1)),
            (fun(Target_N68747) -> (erlang:get({Target_N68747, '$class'})):append(Target_N68747, FOR_RESOURCE) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            (fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):append(Target_N68778, Resource) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            lists:foreach(fun(Index) ->
                (fun(Target_N68817) -> (erlang:get({Target_N68817, '$class'})):append(Target_N68817, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
                erlang:put({local, ?MODULE, 'N67125', featureInterface}, array:get(Index, erlang:get({List, objectArray}))),
                case (fun(Target_N68921) -> (erlang:get({Target_N68921, '$class'})):isFeature(Target_N68921) end)(erlang:get({local, ?MODULE, 'N67125', featureInterface})) of
                    true ->
                    (fun(Target_N68945) -> (erlang:get({Target_N68945, '$class'})):append(Target_N68945, (fun(Target_N68962) -> (erlang:get({Target_N68962, '$class'})):toString(Target_N68962, erlang:get({local, ?MODULE, 'N67125', featureInterface})) end)('StringUtil':getInstance())) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
                    (fun(Target_N69003) -> (erlang:get({Target_N69003, '$class'})):append(Target_N69003, HAS_KEY) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
                    (fun(Target_N69034) -> (erlang:get({Target_N69034, '$class'})):appendint(Target_N69034, (fun(Target_N69051) -> (erlang:get({Target_N69051, '$class'})):size(Target_N69051) end)((fun(Target_N69058) -> (erlang:get({Target_N69058, '$class'})):getHashtable(Target_N69058) end)(erlang:get({local, ?MODULE, 'N67125', featureInterface})))) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
                    (fun(Target_N69081) -> (erlang:get({Target_N69081, '$class'})):append(Target_N69081, RESOURCES_LABEL) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            erlang:error({'Exception', (fun(Target_N69194) -> (erlang:get({Target_N69194, '$class'})):toString(Target_N69194) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer}))});
            false ->
            erlang:put({local, ?MODULE, 'N67125', stringBuffer}, 'StringMaker':new()),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67125', featureInterface}, array:get(Index, erlang:get({List, objectArray}))),
                (fun(Target_N67752) -> (erlang:get({Target_N67752, '$class'})):append(Target_N67752, (fun(Target_N67769) -> (erlang:get({Target_N67769, '$class'})):toString(Target_N67769) end)(erlang:get({local, ?MODULE, 'N67125', featureInterface}))) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
                (fun(Target_N67791) -> (erlang:get({Target_N67791, '$class'})):append(Target_N67791, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer}))
            end, lists:seq(0, Size - 1)),
            Result = (fun(Target_N67919) -> (erlang:get({Target_N67919, '$class'})):toString(Target_N67919) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            (fun(Target_N67954) -> (erlang:get({Target_N67954, '$class'})):delete(Target_N67954, 0, (fun(Target_N67975) -> (erlang:get({Target_N67975, '$class'})):length(Target_N67975) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer}))) end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer})),
            erlang:error({'Exception', (fun(Target_N68010) -> (erlang:get({Target_N68010, '$class'})):toString(Target_N68010) end)((fun(Target_N68017) -> (erlang:get({Target_N68017, '$class'})):append(Target_N68017, Result) end)((fun(Target_N68024) -> (erlang:get({Target_N68024, '$class'})):append(Target_N68024, " Resource Factories Available: ") end)((fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):append(Target_N68031, Resource) end)((fun(Target_N68038) -> (erlang:get({Target_N68038, '$class'})):append(Target_N68038, "No feature resource type available for Resource: ") end)(erlang:get({local, ?MODULE, 'N67125', stringBuffer}))))))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getBasicAnimationInterfaceFactoryInstance(This, Argument1) ->
    'FeaturedResourceFactory':getBasicAnimationInterfaceFactoryInstance(This, Argument1).

