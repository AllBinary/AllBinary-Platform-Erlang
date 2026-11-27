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
% package org.allbinary.animation.resource
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable

-module('BaseResourceAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements FeatureResourceAnimationInterfaceFactoryInterface
-allbinary_implements(['FeatureResourceAnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, hashtable, undefined),
    allbinary_java:init_field(This, rectangleHashtable, undefined),
    allbinary_java:init_field(This, rectangleArrayOfArraysHashtable, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, initialized, false),
    ok.


new(Name, Hashtable, RectangleHashtable, RectangleArrayHashtable) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Hashtable, RectangleHashtable, RectangleArrayHashtable),
    This.

'$init'(This, Name, Hashtable, RectangleHashtable, RectangleArrayHashtable) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, hashtable}, Hashtable),
        erlang:put({This, rectangleHashtable}, RectangleHashtable),
        erlang:put({This, rectangleArrayOfArraysHashtable}, RectangleArrayHashtable),
        erlang:put({This, name}, Name).

getName(This) ->
        erlang:get({This, name}).

% throws Exception
init(This, Level) when is_integer(Level) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66605) -> (erlang:get({Target_N66605, '$class'})):putF(Target_N66605, (fun(Target_N66625) -> (erlang:get({Target_N66625, '$class'})):toString(Target_N66625) end)((fun(Target_N66632) -> (erlang:get({Target_N66632, '$class'})):append(Target_N66632, (fun(Target_N66668) -> (erlang:get({Target_N66668, '$class'})):toString(Target_N66668) end)(erlang:get({This, hashtable}))) end)((fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):append(Target_N66639, "Available List of Animations: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setInitialized(This, true).

% throws Exception
initImageCache(This, ImageCache, Level) when is_integer(Level) ->
        ok.

% throws Exception
add(This, Resource, AnimationInterfaceFactoryInterface) when (is_list(Resource) orelse Resource =:= undefined) ->
        case (fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):containsKey(Target_N66886, Resource) end)(erlang:get({This, hashtable})) of
            true ->
            erlang:error({'Exception', (fun(Target_N66949) -> (erlang:get({Target_N66949, '$class'})):toString(Target_N66949) end)((fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):append(Target_N66956, Resource) end)((fun(Target_N66963) -> (erlang:get({Target_N66963, '$class'})):append(Target_N66963, "Resource Already Created: ") end)('StringMaker':new())))});
            false -> ok
        end,
        (fun(Target_N67016) -> (erlang:get({Target_N67016, '$class'})):put(Target_N67016, Resource, AnimationInterfaceFactoryInterface) end)(erlang:get({This, hashtable})).

% throws Exception
getBasicAnimationInterfaceFactoryInstance(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        BasicAnimationInterfaceFactoryInterfaceCanBeNull = (fun(Target_N67160) -> (erlang:get({Target_N67160, '$class'})):get(Target_N67160, Resource) end)(erlang:get({This, hashtable})),
        case (BasicAnimationInterfaceFactoryInterfaceCanBeNull =:= undefined) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('NullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY'))});
            false -> ok
        end,
        BasicAnimationInterfaceFactoryInterfaceCanBeNull
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getRectangle(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        RectangleCanBeNull = (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):get(Target_N67378, Resource) end)(erlang:get({This, rectangleHashtable})),
        case (RectangleCanBeNull =:= undefined) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))});
            false -> ok
        end,
        RectangleCanBeNull
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addRectangle(This, Resource, Rectangle) when (is_list(Resource) orelse Resource =:= undefined) ->
        (fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):put(Target_N67579, Resource, Rectangle) end)(erlang:get({This, rectangleHashtable})).

% throws Exception
getRectangleArrayOfArrays(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        ValueCanBeNull = (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):get(Target_N67717, Resource) end)(erlang:get({This, rectangleArrayOfArraysHashtable})),
        case (ValueCanBeNull =/= undefined) of
            true ->
            RectangleArrayOfArrays = ValueCanBeNull,
            throw({'$return', RectangleArrayOfArrays});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('RectangleFactory', 'ARRAY_OF_ARRAYS'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addRectangleArrayOfArrays(This, Resource, RectangleArrayOfArrays) when (is_list(Resource) orelse Resource =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined) ->
        (fun(Target_N67998) -> (erlang:get({Target_N67998, '$class'})):put(Target_N67998, Resource, RectangleArrayOfArrays) end)(erlang:get({This, rectangleArrayOfArraysHashtable})).

isFeature(This) ->
        false.

isLoadingLevel(This, Level) when is_integer(Level) ->
        try
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        case (Level =:= (fun(Target_N68245) -> (erlang:get({Target_N68245, '$class'})):getLevel(Target_N68245) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_ALL'}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        (fun(Target_N68364) -> (erlang:get({Target_N68364, '$class'})):toString(Target_N68364) end)((fun(Target_N68371) -> (erlang:get({Target_N68371, '$class'})):append(Target_N68371, erlang:get({This, name})) end)((fun(Target_N68378) -> (erlang:get({Target_N68378, '$class'})):append(Target_N68378, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N68385) -> (erlang:get({Target_N68385, '$class'})):append(Target_N68385, erlang:get({'CommonSeps':getInstance(), 'SEMICOLON'})) end)((fun(Target_N68392) -> (erlang:get({Target_N68392, '$class'})):append(Target_N68392, 'Class':getName(erlang:get({This, '$class'}))) end)('StringMaker':new()))))).

getHashtable(This) ->
        erlang:get({This, hashtable}).

getRectangleHashtable(This) ->
        erlang:get({This, rectangleHashtable}).

getRectangleArrayOfArraysHashtable(This) ->
        erlang:get({This, rectangleArrayOfArraysHashtable}).

setInitialized(This, Initialized) when is_boolean(Initialized) ->
        erlang:put({This, initialized}, Initialized).

isInitialized(This) ->
        erlang:get({This, initialized}).

