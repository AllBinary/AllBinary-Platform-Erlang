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
% package org.allbinary.business.category.store.theme
% import java.util.HashMap
% import org.allbinary.business.category.CategoryFactoryInterface
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.business.category.CategoryUtil
% import org.allbinary.business.category.properties.CategoryPropertiesFactory
% import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
% import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreThemeCategoryFactory').
-allbinary_package('org.allbinary.business.category.store.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryFactoryInterface
-allbinary_implements(['CategoryFactoryInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        case (fun(Target_N66255) -> (get({Target_N66255, '$class'})):contains(Target_N66255, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)");
            false -> ok
        end,
        put({This, transformInfoInterface}, TransformInfoInterface).

getRootInstance(This) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'RootStoreThemeCategoryPropertiesFactory':new(get({This, transformInfoInterface})),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), CategoryPropertiesFactoryInterface, 0)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66578) -> (get({Target_N66578, '$class'})):contains(Target_N66578, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getRootInstance()", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRootInstance(This, CategoryAbPath) ->
        try
        try
            Level = 'CategoryUtil':getPathLevel(CategoryAbPath),
            CategoryPropertiesFactoryInterface = 'RootStoreThemeCategoryPropertiesFactory':new(get({This, transformInfoInterface}), CategoryAbPath),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66964) -> (get({Target_N66964, '$class'})):contains(Target_N66964, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getRootInstance(String)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRootInstanceFromNode(This, Node) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'RootStoreThemeCategoryPropertiesFactory':new(get({This, transformInfoInterface}), Node),
            CategoryPath = 'AbPath':new('CategoryUtil':getNameFromNode(Node), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Level = 'CategoryUtil':getPathLevel(CategoryPath),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), Node, CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67471) -> (get({Target_N67471, '$class'})):contains(Target_N67471, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getRootInstance(node)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance(This, CategoryPath, Level) when (is_list(CategoryPath) orelse CategoryPath =:= undefined), is_integer(Level) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPath),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67812) -> (get({Target_N67812, '$class'})):contains(Target_N67812, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(String, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Node, Level) when is_integer(Level) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68554) -> (get({Target_N68554, '$class'})):contains(Target_N68554, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(Node, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getInstance(HashMap categoryPropertiesHashMap, INT level) has the same guards as an earlier clause
.

getInstance__LString_2I(This, CategoryPath, Level) when (is_list(CategoryPath) orelse CategoryPath =:= undefined), is_integer(Level) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPath),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67812) -> (get({Target_N67812, '$class'})):contains(Target_N67812, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(String, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance__LNode_2I(This, Node, Level) when is_integer(Level) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68554) -> (get({Target_N68554, '$class'})):contains(Target_N68554, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(Node, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance__LHashMap_2I(This, CategoryPropertiesHashMap, Level) when is_integer(Level) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPropertiesHashMap),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), CategoryPropertiesFactoryInterface, Level)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69288) -> (get({Target_N69288, '$class'})):contains(Target_N69288, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(HashMap)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance(This, RootCategoryInterface, ParentCategoryInterface, CategoryPath) when (is_list(CategoryPath) orelse CategoryPath =:= undefined) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPath),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68178) -> (get({Target_N68178, '$class'})):contains(Target_N68178, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface , String, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, RootCategoryInterface, ParentCategoryInterface, Node) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68916) -> (get({Target_N68916, '$class'})):contains(Target_N68916, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, Node, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap) has the same guards as an earlier clause
.

getInstance__LCategoryInterface_2LCategoryInterface_2LString_2(This, RootCategoryInterface, ParentCategoryInterface, CategoryPath) when (is_list(CategoryPath) orelse CategoryPath =:= undefined) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPath),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68178) -> (get({Target_N68178, '$class'})):contains(Target_N68178, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface , String, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(This, RootCategoryInterface, ParentCategoryInterface, Node) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68916) -> (get({Target_N68916, '$class'})):contains(Target_N68916, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, Node, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesHashMap) ->
        try
        try
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPropertiesHashMap),
            throw({'$return', 'StoreThemeCategory':new(get({This, transformInfoInterface}), RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69654) -> (get({Target_N69654, '$class'})):contains(Target_N69654, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, HashMap)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.





