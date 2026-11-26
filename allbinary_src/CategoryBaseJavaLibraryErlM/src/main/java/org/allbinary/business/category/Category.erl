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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.category.hierarchy.CategoryHierarchy
% import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface
% import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
% import org.allbinary.business.category.properties.CategoryPropertiesInterface
% import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('Category').
-allbinary_package('org.allbinary.business.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryInterface
-allbinary_implements(['CategoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'NOT_ROOT'}, "This is not the root so it has no file path."),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, categoryHierarchyInterface, undefined),
    allbinary_java:init_field(This, categoryPropertiesInterface, undefined),
    erlang:put({This, childCategoryVector}, 'BasicArrayListD':new()),
    erlang:put({This, typeVector}, 'BasicArrayListD':new()),
    erlang:put({This, 'PROPERTIES'}, 1),
    erlang:put({This, 'CATEGORY'}, 0),
    ok.


new(CategoryPropertiesFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryPropertiesFactoryInterface),
    This.

'$init'(This, CategoryPropertiesFactoryInterface) ->
    init_fields(This),
        case (fun(Target_N66537) -> (erlang:get({Target_N66537, '$class'})):contains(Target_N66537, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):putF(Target_N66596, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, "Category(CategoryPropertiesFactoryInterface)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, categoryPropertiesInterface}, (erlang:get({CategoryPropertiesFactoryInterface, '$class'})):getInstance(CategoryPropertiesFactoryInterface)),
        erlang:put({This, categoryHierarchyInterface}, 'CategoryHierarchy':new(This, This)),
        (erlang:get({This, '$class'})):log(This).

new(CategoryPropertiesFactoryInterface, Level) when is_integer(Level) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryPropertiesFactoryInterface, Level),
    This.

'$init'(This, CategoryPropertiesFactoryInterface, Level) when is_integer(Level) ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, (erlang:get({CategoryPropertiesFactoryInterface, '$class'})):getInstance(CategoryPropertiesFactoryInterface)),
        erlang:put({This, categoryHierarchyInterface}, 'CategoryHierarchy':new(This, This, Level)),
        (erlang:get({This, '$class'})):log(This).

new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface),
    This.

'$init'(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface) ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, (erlang:get({CategoryPropertiesFactoryInterface, '$class'})):getInstance(CategoryPropertiesFactoryInterface)),
        erlang:put({This, categoryHierarchyInterface}, 'CategoryHierarchy':new(RootCategoryInterface, ParentCategoryInterface)),
        (erlang:get({This, '$class'})):log(This).

% throws Exception
getKey(This) ->
        (fun(Target_N67207) -> (erlang:get({Target_N67207, '$class'})):getKey(Target_N67207) end)(erlang:get({This, categoryPropertiesInterface})).

% throws Exception
getRootFilePath(This) ->
        erlang:put({local, ?MODULE, 'N67302', rootAbPath}, 'AbPath':new(erlang:get(allbinary_java:static_key('Category', 'NOT_ROOT')), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        CategoryInterface = (fun(Target_N67395) -> (erlang:get({Target_N67395, '$class'})):getRoot(Target_N67395) end)(erlang:get({This, categoryHierarchyInterface})),
        case (fun(Target_N67433) -> (erlang:get({Target_N67433, '$class'})):isRoot(Target_N67433) end)((erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface)) of
            true ->
            RootCategoryPropertiesInterface = (erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface),
            erlang:put({local, ?MODULE, 'N67302', rootAbPath}, (erlang:get({RootCategoryPropertiesInterface, '$class'})):getRootFilePath(RootCategoryPropertiesInterface));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67302', rootAbPath}).

% throws Exception
getFilePath(This) ->
        'AbPath':new(allbinary_java:string_concat([(fun(Target_N67626) -> (erlang:get({Target_N67626, '$class'})):toString(Target_N67626) end)((erlang:get({This, '$class'})):getRootFilePath(This)), (fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):toString(Target_N67645) end)((fun(Target_N67652) -> (erlang:get({Target_N67652, '$class'})):getPath(Target_N67652, (erlang:get({This, '$class'})):getHierarchy(This)) end)((erlang:get({This, '$class'})):getProperties(This)))]), (fun(Target_N67687) -> (erlang:get({Target_N67687, '$class'})):getFileName(Target_N67687) end)((erlang:get({This, '$class'})):getProperties(This))).

% throws Exception
getWebAppPath(This) ->
        CategoryInterface = (fun(Target_N67761) -> (erlang:get({Target_N67761, '$class'})):getRoot(Target_N67761) end)(erlang:get({This, categoryHierarchyInterface})),
        (fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):getWebAppPath(Target_N67799) end)((erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface)).

% throws Exception
getPath(This) ->
        (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):getPath(Target_N67868, erlang:get({This, categoryHierarchyInterface})) end)(erlang:get({This, categoryPropertiesInterface})).

addChildProperty(This, CategoryPropertiesInterface) ->
        (fun(Target_N67946) -> (erlang:get({Target_N67946, '$class'})):add(Target_N67946, erlang:get({This, 'PROPERTIES'})) end)(erlang:get({This, typeVector})),
        (fun(Target_N67983) -> (erlang:get({Target_N67983, '$class'})):add(Target_N67983, CategoryPropertiesInterface) end)(erlang:get({This, childCategoryVector})).

addChild(This, CategoryInterface) ->
        (erlang:get({This, '$class'})):removeDuplicateChild(This, CategoryInterface),
        case (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):contains(Target_N68097, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):putF(Target_N68156, "adding", This, "addChild") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        ChildCategoryHierarchyInterface = (erlang:get({CategoryInterface, '$class'})):getHierarchy(CategoryInterface),
        (erlang:get({ChildCategoryHierarchyInterface, '$class'})):setParent(ChildCategoryHierarchyInterface, This),
        (erlang:get({ChildCategoryHierarchyInterface, '$class'})):setRoot(ChildCategoryHierarchyInterface, (fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):getRoot(Target_N68286) end)((erlang:get({This, '$class'})):getHierarchy(This))),
        (erlang:get({CategoryInterface, '$class'})):setHierarchy(CategoryInterface, ChildCategoryHierarchyInterface),
        (fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):add(Target_N68342, erlang:get({This, 'CATEGORY'})) end)(erlang:get({This, typeVector})),
        (fun(Target_N68379) -> (erlang:get({Target_N68379, '$class'})):add(Target_N68379, CategoryInterface) end)(erlang:get({This, childCategoryVector})).

getChildNodes(This) ->
        erlang:get({This, childCategoryVector}).

removeChild(This, CategoryInterface) ->
        RemovalVector = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N68497', bool_return}, false),
        Size = (fun(Target_N68596) -> (erlang:get({Target_N68596, '$class'})):size(Target_N68596) end)(erlang:get({This, childCategoryVector})),
        lists:foreach(fun(Index) ->
            case (erlang:get({This, 'CATEGORY'}) =:= (fun(Target_N68653) -> (erlang:get({Target_N68653, '$class'})):get(Target_N68653, Index) end)(erlang:get({This, typeVector}))) of
                true ->
                AnyType = (fun(Target_N68700) -> (erlang:get({Target_N68700, '$class'})):get(Target_N68700, Index) end)(erlang:get({This, childCategoryVector})),
                CurrentCategoryInterface = AnyType,
                case ((fun(Target_N68800) -> (erlang:get({Target_N68800, '$class'})):compareTo(Target_N68800, (fun(Target_N68833) -> (erlang:get({Target_N68833, '$class'})):getValue(Target_N68833) end)((erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface))) end)((fun(Target_N68807) -> (erlang:get({Target_N68807, '$class'})):getValue(Target_N68807) end)((erlang:get({CurrentCategoryInterface, '$class'})):getProperties(CurrentCategoryInterface))) =:= 0) of
                    true ->
                    (erlang:get({RemovalVector, '$class'})):add(RemovalVector, CurrentCategoryInterface),
                    erlang:put({local, ?MODULE, 'N68497', bool_return}, true);
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):removal(This, RemovalVector),
        erlang:get({local, ?MODULE, 'N68497', bool_return}).

removal(This, RemovalVector) ->
        RemovalSize = (erlang:get({RemovalVector, '$class'})):size(RemovalVector),
        lists:foreach(fun(Index) ->
            AnyType = (erlang:get({RemovalVector, '$class'})):get(RemovalVector, Index),
            ObjectIndex = (fun(Target_N69204) -> (erlang:get({Target_N69204, '$class'})):indexOf(Target_N69204, AnyType) end)(erlang:get({This, childCategoryVector})),
            (fun(Target_N69249) -> (erlang:get({Target_N69249, '$class'})):remove(Target_N69249, ObjectIndex) end)(erlang:get({This, typeVector})),
            (fun(Target_N69283) -> (erlang:get({Target_N69283, '$class'})):remove(Target_N69283, ObjectIndex) end)(erlang:get({This, childCategoryVector}))
        end, lists:seq(0, RemovalSize - 1)).

removeDuplicateChild(This, CategoryInterface) ->
        RemovalVector = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N69421', bool_return}, false),
        Size = (fun(Target_N69520) -> (erlang:get({Target_N69520, '$class'})):size(Target_N69520) end)(erlang:get({This, childCategoryVector})),
        try lists:foreach(fun(Index) ->
            AnyType = (fun(Target_N69570) -> (erlang:get({Target_N69570, '$class'})):get(Target_N69570, Index) end)(erlang:get({This, childCategoryVector})),
            case (erlang:get({This, 'PROPERTIES'}) =:= (fun(Target_N69634) -> (erlang:get({Target_N69634, '$class'})):get(Target_N69634, Index) end)(erlang:get({This, typeVector}))) of
                true ->
                erlang:put({local, ?MODULE, 'N69421', categoryPropertiesInterface}, AnyType),
                case ((fun(Target_N69997) -> (erlang:get({Target_N69997, '$class'})):compareTo(Target_N69997, (fun(Target_N70030) -> (erlang:get({Target_N70030, '$class'})):getValue(Target_N70030) end)(erlang:get({local, ?MODULE, 'N69421', categoryPropertiesInterface}))) end)((fun(Target_N70004) -> (erlang:get({Target_N70004, '$class'})):getValue(Target_N70004) end)((erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface))) =:= 0) of
                    true ->
                    (erlang:get({RemovalVector, '$class'})):add(RemovalVector, erlang:get({local, ?MODULE, 'N69421', categoryPropertiesInterface})),
                    erlang:put({local, ?MODULE, 'N69421', bool_return}, true),
                    throw('$break');
                    false -> ok
                end;
                false ->
                case (erlang:get({This, 'CATEGORY'}) =:= (fun(Target_N69683) -> (erlang:get({Target_N69683, '$class'})):get(Target_N69683, Index) end)(erlang:get({This, typeVector}))) of
                true ->
                ExistingCategoryInterface = AnyType,
                erlang:put({local, ?MODULE, 'N69421', categoryPropertiesInterface}, (erlang:get({ExistingCategoryInterface, '$class'})):getProperties(ExistingCategoryInterface)),
                case ((fun(Target_N69816) -> (erlang:get({Target_N69816, '$class'})):compareTo(Target_N69816, (fun(Target_N69849) -> (erlang:get({Target_N69849, '$class'})):getValue(Target_N69849) end)(erlang:get({local, ?MODULE, 'N69421', categoryPropertiesInterface}))) end)((fun(Target_N69823) -> (erlang:get({Target_N69823, '$class'})):getValue(Target_N69823) end)((erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface))) =:= 0) of
                    true ->
                    (erlang:get({RemovalVector, '$class'})):add(RemovalVector, ExistingCategoryInterface),
                    erlang:put({local, ?MODULE, 'N69421', bool_return}, true),
                    throw('$break');
                    false -> ok
                end;
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
        (erlang:get({This, '$class'})):removal(This, RemovalVector),
        erlang:get({local, ?MODULE, 'N69421', bool_return}).

% throws Exception
isLeaf(This) ->
        try
        case (erlang:get({This, childCategoryVector}) =:= undefined) of
            true ->
            erlang:error({'Exception', "Category Error"});
            false -> ok
        end,
        case ((fun(Target_N70333) -> (erlang:get({Target_N70333, '$class'})):size(Target_N70333) end)(erlang:get({This, childCategoryVector})) =:= 0) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getProperties(This) ->
        erlang:get({This, categoryPropertiesInterface}).

setProperties(This, CategoryPropertiesInterface) ->
        erlang:put({This, categoryPropertiesInterface}, CategoryPropertiesInterface).

getHierarchy(This) ->
        erlang:get({This, categoryHierarchyInterface}).

setHierarchy(This, CategoryHierarchyInterface) ->
        erlang:put({This, categoryHierarchyInterface}, CategoryHierarchyInterface).

% throws Exception
isValid(This) ->
        try
        case (not (fun(Target_N70668) -> (erlang:get({Target_N70668, '$class'})):booleanValue(Target_N70668) end)((fun(Target_N70675) -> (erlang:get({Target_N70675, '$class'})):isValid(Target_N70675) end)(erlang:get({This, categoryPropertiesInterface})))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Size = (fun(Target_N70742) -> (erlang:get({Target_N70742, '$class'})):size(Target_N70742) end)(erlang:get({This, childCategoryVector})),
        lists:foreach(fun(Index) ->
            AnyType = (fun(Target_N70792) -> (erlang:get({Target_N70792, '$class'})):get(Target_N70792, Index) end)(erlang:get({This, childCategoryVector})),
            case (erlang:get({This, 'PROPERTIES'}) =:= (fun(Target_N70856) -> (erlang:get({Target_N70856, '$class'})):get(Target_N70856, Index) end)(erlang:get({This, typeVector}))) of
                true ->
                CategoryPropertiesInterface = AnyType,
                case (not (fun(Target_N71110) -> (erlang:get({Target_N71110, '$class'})):booleanValue(Target_N71110) end)((erlang:get({CategoryPropertiesInterface, '$class'})):isValid(CategoryPropertiesInterface))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false ->
                case (erlang:get({This, 'CATEGORY'}) =:= (fun(Target_N70905) -> (erlang:get({Target_N70905, '$class'})):get(Target_N70905, Index) end)(erlang:get({This, typeVector}))) of
                true ->
                CategoryInterface = AnyType,
                case (not (fun(Target_N70995) -> (erlang:get({Target_N70995, '$class'})):booleanValue(Target_N70995) end)((erlang:get({CategoryInterface, '$class'})):isValid(CategoryInterface))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toValidationInfoDoc(This) ->
        undefined.

% throws Exception
toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
validationInfo(This) ->
        undefined.

% throws Exception
toHashMap(This) ->
        CategoryHashMap = (fun(Target_N71472) -> (erlang:get({Target_N71472, '$class'})):toHashMap(Target_N71472) end)(erlang:get({This, categoryPropertiesInterface})),
        CategoryHashMap.

% throws Exception
toVector(This) ->
        CategoryVector = (fun(Target_N71571) -> (erlang:get({Target_N71571, '$class'})):toVector(Target_N71571) end)(erlang:get({This, categoryPropertiesInterface})),
        (erlang:get({CategoryVector, '$class'})):add(CategoryVector, erlang:get({This, childCategoryVector})),
        CategoryVector.

% throws Exception
log(This) ->
        case (fun(Target_N71696) -> (erlang:get({Target_N71696, '$class'})):contains(Target_N71696, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Category Name: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71838) -> (erlang:get({Target_N71838, '$class'})):getValue(Target_N71838) end)(erlang:get({This, categoryPropertiesInterface}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nPath = "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71907) -> (erlang:get({Target_N71907, '$class'})):toString(Target_N71907) end)((erlang:get({This, '$class'})):getPath(This))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nFile Path: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71976) -> (erlang:get({Target_N71976, '$class'})):toString(Target_N71976) end)((erlang:get({This, '$class'})):getFilePath(This))),
            (fun(Target_N72001) -> (erlang:get({Target_N72001, '$class'})):putF(Target_N72001, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "log()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

