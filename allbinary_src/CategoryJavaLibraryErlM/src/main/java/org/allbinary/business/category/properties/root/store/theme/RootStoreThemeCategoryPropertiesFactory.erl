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
% package org.allbinary.business.category.properties.root.store.theme
% import java.util.HashMap
% import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
% import org.allbinary.business.category.properties.CategoryPropertiesInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('RootStoreThemeCategoryPropertiesFactory').
-allbinary_package('org.allbinary.business.category.properties.root.store.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryPropertiesFactoryInterface
-allbinary_implements(['CategoryPropertiesFactoryInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, categoryPropertiesInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, 'RootStoreThemeCategoryProperties':new(TransformInfoInterface)).

new(TransformInfoInterface, AbPath) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, AbPath),
    This.

'$init'(This, TransformInfoInterface, AbPath) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AbPath, 'Node')), '$ctor_N66275'}, {(allbinary_java:instance_of(AbPath, 'HashMap')), '$ctor_N66408'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66142} -> apply(?MODULE, AllBinaryCtor_N66142, [This, TransformInfoInterface, AbPath]);
        false ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, 'RootStoreThemeCategoryProperties':new(TransformInfoInterface, AbPath))
    end
% no separate public constructor clause for guards already emitted

% no separate public constructor clause for guards already emitted
.

'$ctor_N66275'(This, TransformInfoInterface, Node) ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, 'RootStoreThemeCategoryProperties':new(TransformInfoInterface, Node)).

'$ctor_N66408'(This, TransformInfoInterface, CategoryPropertiesHashMap) ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, 'RootStoreThemeCategoryProperties':new(TransformInfoInterface, CategoryPropertiesHashMap)).



getInstance(This) ->
        try
        try
            throw({'$return', erlang:get({This, categoryPropertiesInterface})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            case (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):contains(Target_N66649, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):put(Target_N66708, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

