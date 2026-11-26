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
% package org.allbinary.business.category.store
% import org.allbinary.business.category.Category
% import org.allbinary.business.category.CategoryAbstractFactory
% import org.allbinary.business.category.CategoryFactoryInterface
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.business.category.CategoryUtil
% import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
% import org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreCategoryFactory').
-allbinary_package('org.allbinary.business.category.store').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryFactoryInterface
-allbinary_super(['CategoryAbstractFactory']).
-allbinary_implements(['CategoryFactoryInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CategoryAbstractFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    'CategoryAbstractFactory':'$init'(This),
    init_fields(This),
        case (fun(Target_N66186) -> (erlang:get({Target_N66186, '$class'})):contains(Target_N66186, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66245) -> (erlang:get({Target_N66245, '$class'})):putF(Target_N66245, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, transformInfoInterface}, TransformInfoInterface).

getRootInstance(This) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'RootStoreCategoryPropertiesFactory':new(erlang:get({This, transformInfoInterface})),
            throw({'$return', 'Category':new(CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66494) -> (erlang:get({Target_N66494, '$class'})):contains(Target_N66494, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66553) -> (erlang:get({Target_N66553, '$class'})):put(Target_N66553, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(String, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRootInstance(This, CategoryPath) ->
        try
        try
            Level = 'CategoryUtil':getPathLevel(CategoryPath),
            CategoryPropertiesFactoryInterface = 'RootStoreCategoryPropertiesFactory':new(erlang:get({This, transformInfoInterface}), CategoryPath),
            throw({'$return', 'Category':new(CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):contains(Target_N66869, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):put(Target_N66928, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(String, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRootInstanceFromNode(This, Node) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'RootStoreCategoryPropertiesFactory':new(erlang:get({This, transformInfoInterface}), Node),
            CategoryPath = 'AbPath':new('CategoryUtil':getNameFromNode(Node), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Level = 'CategoryUtil':getPathLevel(CategoryPath),
            throw({'$return', 'Category':new(CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67354) -> (erlang:get({Target_N67354, '$class'})):contains(Target_N67354, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67413) -> (erlang:get({Target_N67413, '$class'})):put(Target_N67413, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(String, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

