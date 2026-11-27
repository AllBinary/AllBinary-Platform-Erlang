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
% package org.allbinary.business.category.properties
% import java.util.HashMap
% import org.allbinary.business.category.CategoryData
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.business.category.CategoryUtil
% import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlData
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryProperties').
-allbinary_package('org.allbinary.business.category.properties').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryPropertiesInterface
-allbinary_implements(['CategoryPropertiesInterface']).

static_init() ->
    erlang:put({?MODULE, 'MAXDEPTH'}, 100),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, category, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This;
new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, category}, Name);
'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'HashMap')), '$ctor_N66470'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66381} -> apply(?MODULE, AllBinaryCtor_N66381, [This, Node]);
        false ->
    init_fields(This),
        erlang:put({This, category}, 'CategoryUtil':getNameFromNode(Node))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66470'(This, CategoryPropertiesHashMap) ->
    init_fields(This),
        erlang:put({This, category}, allbinary_java:to_string((erlang:get({CategoryPropertiesHashMap, '$class'})):get(CategoryPropertiesHashMap, erlang:get({'CategoryData':getInstance(), 'NAME'})))).



isRealRoot(This) ->
        false.

isRoot(This) ->
        false.

getKey(This) ->
        (erlang:get({This, '$class'})):getValue(This).

getValue(This) ->
        erlang:get({This, category}).

% throws Exception
getPath(This, CategoryHierarchyInterface) ->
        AbPathData = 'AbPathData':getInstance(),
        PathStringBuffer = 'StringMaker':new(),
        List = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N66772', nextParentCategoryInterface}, (erlang:get({CategoryHierarchyInterface, '$class'})):getParent(CategoryHierarchyInterface)),
        case (This =/= (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):getProperties(Target_N66975) end)(erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface}))) of
            true ->
            erlang:put({local, ?MODULE, 'N66772', depthIndex}, 0),
            try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface}) =/= undefined) of true ->
                case (fun(Target_N67035) -> (erlang:get({Target_N67035, '$class'})):isRealRoot(Target_N67035) end)((fun(Target_N67042) -> (erlang:get({Target_N67042, '$class'})):getProperties(Target_N67042) end)(erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface}))) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                case (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):isRoot(Target_N67077) end)((fun(Target_N67084) -> (erlang:get({Target_N67084, '$class'})):getProperties(Target_N67084) end)(erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface}))) of
                    true ->
                    (erlang:get({List, '$class'})):addAt(List, 0, (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):toString(Target_N67285) end)((fun(Target_N67292) -> (erlang:get({Target_N67292, '$class'})):getPath(Target_N67292) end)(erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface}))));
                    false ->
                    (erlang:get({PathStringBuffer, '$class'})):delete(PathStringBuffer, 0, (erlang:get({PathStringBuffer, '$class'})):length(PathStringBuffer)),
                    (erlang:get({List, '$class'})):addAt(List, 0, (fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):toString(Target_N67173) end)((fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):append(Target_N67180, (fun(Target_N67224) -> (erlang:get({Target_N67224, '$class'})):getValue(Target_N67224) end)((fun(Target_N67231) -> (erlang:get({Target_N67231, '$class'})):getProperties(Target_N67231) end)(erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface})))) end)((erlang:get({PathStringBuffer, '$class'})):append(PathStringBuffer, erlang:get({AbPathData, 'SEPARATOR'})))))
                end,
                case (erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface}) =:= (fun(Target_N67334) -> (erlang:get({Target_N67334, '$class'})):getParent(Target_N67334) end)((fun(Target_N67341) -> (erlang:get({Target_N67341, '$class'})):getHierarchy(Target_N67341) end)(erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface})))) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66772', nextParentCategoryInterface}, (fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):getParent(Target_N67389) end)((fun(Target_N67396) -> (erlang:get({Target_N67396, '$class'})):getHierarchy(Target_N67396) end)(erlang:get({local, ?MODULE, 'N66772', nextParentCategoryInterface})))),
                erlang:put({local, ?MODULE, 'N66772', depthIndex}, erlang:get({local, ?MODULE, 'N66772', depthIndex}) + 1),
                case (erlang:get({local, ?MODULE, 'N66772', depthIndex}) > erlang:get(allbinary_java:static_key('CategoryProperties', 'MAXDEPTH'))) of
                    true ->
                    erlang:error({'Exception', "Probably Major Error"});
                    false -> ok
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end;
            false -> ok
        end,
        (erlang:get({PathStringBuffer, '$class'})):delete(PathStringBuffer, 0, (erlang:get({PathStringBuffer, '$class'})):length(PathStringBuffer)),
        (fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):append(Target_N67571, (erlang:get({This, '$class'})):getValue(This)) end)((erlang:get({PathStringBuffer, '$class'})):append(PathStringBuffer, erlang:get({AbPathData, 'SEPARATOR'}))),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            (erlang:get({PathStringBuffer, '$class'})):append(PathStringBuffer, (erlang:get({List, '$class'})):get(List, Index))
        end, lists:seq(0, Size - 1)),
        (erlang:get({PathStringBuffer, '$class'})):append(PathStringBuffer, erlang:get({AbPathData, 'SEPARATOR'})),
        case (fun(Target_N67853) -> (erlang:get({Target_N67853, '$class'})):contains(Target_N67853, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):putF(Target_N67912, allbinary_java:string_concat(["path = ", (erlang:get({PathStringBuffer, '$class'})):toString(PathStringBuffer)]), This, "getPath") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        'AbPath':new((erlang:get({PathStringBuffer, '$class'})):toString(PathStringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

getFileName(This) ->
        (((erlang:get({This, '$class'})):getValue(This) + erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) + erlang:get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'})).

% throws Exception
getWebAppPath(This) ->
        erlang:error({'Exception', "Not Root"}).

setValue(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, category}, Value).

isValid(This) ->
        erlang:put({local, ?MODULE, 'N68326', returnBoolean}, false),
        case (fun(Target_N68380) -> (erlang:get({Target_N68380, '$class'})):isValidRequired(Target_N68380, erlang:get({This, category}), 1, erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:put({local, ?MODULE, 'N68326', returnBoolean}, true);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68326', returnBoolean}).

toHashMap(This) ->
        CategoryHashMap = (fun(Target_N68532) -> (erlang:get({Target_N68532, '$class'})):createHashMap(Target_N68532) end)('StdUtil':getInstance()),
        (erlang:get({CategoryHashMap, '$class'})):put(CategoryHashMap, erlang:get({'CategoryData':getInstance(), 'NAME'}), erlang:get({This, category})),
        CategoryHashMap.

toVector(This) ->
        CategoryVector = 'BasicArrayListD':new(),
        (erlang:get({CategoryVector, '$class'})):add(CategoryVector, erlang:get({This, category})),
        CategoryVector.

% throws Exception
toValidationInfoDoc(This) ->
        undefined.

% throws Exception
toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
validationInfo(This) ->
        undefined.

