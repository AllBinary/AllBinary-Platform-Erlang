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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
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
            case (fun(Target_N66209) -> (erlang:get({Target_N66209, '$class'})):contains(Target_N66209, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66268) -> (erlang:get({Target_N66268, '$class'})):putF(Target_N66268, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstance(String)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryName),
            throw({'$return', 'Category':new(CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66436) -> (erlang:get({Target_N66436, '$class'})):contains(Target_N66436, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):put(Target_N66495, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(String, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Node) ->
        try
        try
            case (fun(Target_N67139) -> (erlang:get({Target_N67139, '$class'})):contains(Target_N67139, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67198) -> (erlang:get({Target_N67198, '$class'})):putF(Target_N67198, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstance(Node)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'Category':new(CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):contains(Target_N67366, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67425) -> (erlang:get({Target_N67425, '$class'})):put(Target_N67425, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(Node, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance(This, RootCategoryInterface, ParentCategoryInterface, CategoryName) when (is_list(CategoryName) orelse CategoryName =:= undefined) ->
        try
        try
            case (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):contains(Target_N66649, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):putF(Target_N66708, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, String)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryName),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):contains(Target_N66892, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):put(Target_N66951, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface , String, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, RootCategoryInterface, ParentCategoryInterface, Node) ->
        try
        try
            case (fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):contains(Target_N67575, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):putF(Target_N67634, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, Node)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67818) -> (erlang:get({Target_N67818, '$class'})):contains(Target_N67818, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67877) -> (erlang:get({Target_N67877, '$class'})):put(Target_N67877, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, Node, int)", E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):contains(Target_N66649, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):putF(Target_N66708, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, String)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryName),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):contains(Target_N66892, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):put(Target_N66951, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface , String, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(This, RootCategoryInterface, ParentCategoryInterface, Node) ->
        try
        try
            case (fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):contains(Target_N67575, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):putF(Target_N67634, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, Node)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(Node),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67818) -> (erlang:get({Target_N67818, '$class'})):contains(Target_N67818, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67877) -> (erlang:get({Target_N67877, '$class'})):put(Target_N67877, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, Node, int)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesHashMap) ->
        try
        try
            case (fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):contains(Target_N68062, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68121) -> (erlang:get({Target_N68121, '$class'})):putF(Target_N68121, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstance(CategoryInterface, CategoryInterface, HashMap)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryPropertiesFactoryInterface = 'CategoryPropertiesFactory':new(CategoryPropertiesHashMap),
            throw({'$return', 'Category':new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68305) -> (erlang:get({Target_N68305, '$class'})):contains(Target_N68305, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68364) -> (erlang:get({Target_N68364, '$class'})):put(Target_N68364, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(CategoryInterface, CategoryInterface, HashMap)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.




