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
% import org.allbinary.graphics.Rectangle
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
        (fun(Target_N66604) -> (erlang:get({Target_N66604, '$class'})):putF(Target_N66604, (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):toString(Target_N66624) end)((fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):append(Target_N66631, (fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):toString(Target_N66667) end)(erlang:get({This, hashtable}))) end)((fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):append(Target_N66638, "Available List of Animations: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setInitialized(This, true).

% throws Exception
initImageCache(This, ImageCache, Level) when is_integer(Level) ->
        ok.

% throws Exception
add(This, Resource, AnimationInterfaceFactoryInterface) when (is_list(Resource) orelse Resource =:= undefined) ->
        case (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):containsKey(Target_N66885, Resource) end)(erlang:get({This, hashtable})) of
            true ->
            erlang:error({'Exception', (fun(Target_N66948) -> (erlang:get({Target_N66948, '$class'})):toString(Target_N66948) end)((fun(Target_N66955) -> (erlang:get({Target_N66955, '$class'})):append(Target_N66955, Resource) end)((fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):append(Target_N66962, "Resource Already Created: ") end)('StringMaker':new())))});
            false -> ok
        end,
        (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):put(Target_N67015, Resource, AnimationInterfaceFactoryInterface) end)(erlang:get({This, hashtable})).

% throws Exception
getBasicAnimationInterfaceFactoryInstance(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        BasicAnimationInterfaceFactoryInterfaceCanBeNull = (fun(Target_N67159) -> (erlang:get({Target_N67159, '$class'})):get(Target_N67159, Resource) end)(erlang:get({This, hashtable})),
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
        RectangleCanBeNull = (fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):get(Target_N67377, Resource) end)(erlang:get({This, rectangleHashtable})),
        case (RectangleCanBeNull =:= undefined) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))});
            false -> ok
        end,
        RectangleCanBeNull
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addRectangle(This, Resource, Rectangle) when (is_list(Resource) orelse Resource =:= undefined) ->
        (fun(Target_N67576) -> (erlang:get({Target_N67576, '$class'})):put(Target_N67576, Resource, Rectangle) end)(erlang:get({This, rectangleHashtable})).

% throws Exception
getRectangleArrayOfArrays(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        ValueCanBeNull = (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):get(Target_N67713, Resource) end)(erlang:get({This, rectangleArrayOfArraysHashtable})),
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
        (fun(Target_N67991) -> (erlang:get({Target_N67991, '$class'})):put(Target_N67991, Resource, RectangleArrayOfArrays) end)(erlang:get({This, rectangleArrayOfArraysHashtable})).

isFeature(This) ->
        false.

isLoadingLevel(This, Level) when is_integer(Level) ->
        try
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        case (Level =:= (fun(Target_N68237) -> (erlang:get({Target_N68237, '$class'})):getLevel(Target_N68237) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_ALL'}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        (fun(Target_N68356) -> (erlang:get({Target_N68356, '$class'})):toString(Target_N68356) end)((fun(Target_N68363) -> (erlang:get({Target_N68363, '$class'})):append(Target_N68363, erlang:get({This, name})) end)((fun(Target_N68370) -> (erlang:get({Target_N68370, '$class'})):append(Target_N68370, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N68377) -> (erlang:get({Target_N68377, '$class'})):append(Target_N68377, erlang:get({'CommonSeps':getInstance(), 'SEMICOLON'})) end)((fun(Target_N68384) -> (erlang:get({Target_N68384, '$class'})):append(Target_N68384, atom_to_list(erlang:get({This, '$class'}))) end)('StringMaker':new()))))).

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

