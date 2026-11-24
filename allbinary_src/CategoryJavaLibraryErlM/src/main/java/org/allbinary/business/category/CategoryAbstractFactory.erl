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
% package org.allbinary.business.category
% import java.util.HashMap
% import org.allbinary.business.category.properties.CategoryPropertiesFactory
% import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryAbstractFactory').
-allbinary_package('org.allbinary.business.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryFactoryInterface
-allbinary_implements(['CategoryFactoryInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getRootInstance(This) ->
        erlang:error({'RuntimeException'}).

getRootInstance(This, CategoryAbPath) ->
        erlang:error({'RuntimeException'}).

getRootInstanceFromNode(This, Node) ->
        erlang:error({'RuntimeException'}).

getInstance(This, CategoryName) when (is_list(CategoryName) orelse CategoryName =:= undefined) ->
        try
        try
            case (fun(Target_N66209) -> (get({Target_N66209, '$class'})):contains(Target_N66209, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "getInstance(String)");
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryName),
            throw({'$return', 'Category':new(CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66436) -> (get({Target_N66436, '$class'})):contains(Target_N66436, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(String, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Node) ->
        try
        try
            case (fun(Target_N67139) -> (get({Target_N67139, '$class'})):contains(Target_N67139, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "getInstance(Node)");
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'Category':new(CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67366) -> (get({Target_N67366, '$class'})):contains(Target_N67366, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(Node, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance(This, RootCategoryInterface, ParentCategoryInterface, CategoryName) when (is_list(CategoryName) orelse CategoryName =:= undefined) ->
        try
        try
            case (fun(Target_N66649) -> (get({Target_N66649, '$class'})):contains(Target_N66649, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, String)");
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryName),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66892) -> (get({Target_N66892, '$class'})):contains(Target_N66892, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            case (fun(Target_N67575) -> (get({Target_N67575, '$class'})):contains(Target_N67575, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, Node)");
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67818) -> (get({Target_N67818, '$class'})):contains(Target_N67818, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, Node, int)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap) has the same guards as an earlier clause
.

getInstance__LCategoryInterface_2LCategoryInterface_2LString_2(This, RootCategoryInterface, ParentCategoryInterface, CategoryName) when (is_list(CategoryName) orelse CategoryName =:= undefined) ->
        try
        try
            case (fun(Target_N66649) -> (get({Target_N66649, '$class'})):contains(Target_N66649, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, String)");
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryName),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66892) -> (get({Target_N66892, '$class'})):contains(Target_N66892, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            case (fun(Target_N67575) -> (get({Target_N67575, '$class'})):contains(Target_N67575, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, Node)");
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67818) -> (get({Target_N67818, '$class'})):contains(Target_N67818, get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            case (fun(Target_N68062) -> (get({Target_N68062, '$class'})):contains(Target_N68062, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, HashMap)");
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPropertiesHashMap),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68305) -> (get({Target_N68305, '$class'})):contains(Target_N68305, get({'LogConfigTypeFactory':getInstance(), 'CATEGORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, HashMap)", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.




