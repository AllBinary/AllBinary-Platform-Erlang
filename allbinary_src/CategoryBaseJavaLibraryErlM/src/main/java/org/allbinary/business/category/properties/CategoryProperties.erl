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
    put({?MODULE, 'MAXDEPTH'}, 100),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, category, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This;
new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        put({This, category}, Name);
'$init'(This, Node) ->
    init_fields(This),
        put({This, category}, 'CategoryUtil':getNameFromNode(Node))
% unreachable Java constructor overload with the same guards as an earlier clause
.



isRealRoot(This) ->
        false.

isRoot(This) ->
        false.

getKey(This) ->
        (get({This, '$class'})):getValue(This).

getValue(This) ->
        get({This, category}).

% throws Exception
getPath(This, CategoryHierarchyInterface) ->
        AbPathData = 'AbPathData':getInstance(),
        PathStringBuffer = 'StringMaker':new(),
        List = 'BasicArrayListD':new(),
        put({local, nextParentCategoryInterface}, (get({CategoryHierarchyInterface, '$class'})):getParent(CategoryHierarchyInterface)),
        case (This =/= (get({get({local, nextParentCategoryInterface}), '$class'})):getProperties(get({local, nextParentCategoryInterface}))) of
            true ->
            put({local, depthIndex}, 0),
            try (fun Loop() -> case (get({local, nextParentCategoryInterface}) =/= undefined) of true ->
                case (fun(Target_N67035) -> (get({Target_N67035, '$class'})):isRealRoot(Target_N67035) end)((get({get({local, nextParentCategoryInterface}), '$class'})):getProperties(get({local, nextParentCategoryInterface}))) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                case (fun(Target_N67077) -> (get({Target_N67077, '$class'})):isRoot(Target_N67077) end)((get({get({local, nextParentCategoryInterface}), '$class'})):getProperties(get({local, nextParentCategoryInterface}))) of
                    true ->
                    (get({List, '$class'})):addAt(List, 0, (fun(Target_N67285) -> (get({Target_N67285, '$class'})):toString(Target_N67285) end)((get({get({local, nextParentCategoryInterface}), '$class'})):getPath(get({local, nextParentCategoryInterface}))));
                    false ->
                    (get({PathStringBuffer, '$class'})):delete(PathStringBuffer, 0, (get({PathStringBuffer, '$class'})):length(PathStringBuffer)),
                    (get({List, '$class'})):addAt(List, 0, (fun(Target_N67173) -> (get({Target_N67173, '$class'})):toString(Target_N67173) end)((fun(Target_N67180) -> (get({Target_N67180, '$class'})):append(Target_N67180, (fun(Target_N67224) -> (get({Target_N67224, '$class'})):getValue(Target_N67224) end)((get({get({local, nextParentCategoryInterface}), '$class'})):getProperties(get({local, nextParentCategoryInterface})))) end)((get({PathStringBuffer, '$class'})):append(PathStringBuffer, get({AbPathData, 'SEPARATOR'})))))
                end,
                case (get({local, nextParentCategoryInterface}) =:= (fun(Target_N67334) -> (get({Target_N67334, '$class'})):getParent(Target_N67334) end)((get({get({local, nextParentCategoryInterface}), '$class'})):getHierarchy(get({local, nextParentCategoryInterface})))) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                put({local, nextParentCategoryInterface}, (fun(Target_N67389) -> (get({Target_N67389, '$class'})):getParent(Target_N67389) end)((get({get({local, nextParentCategoryInterface}), '$class'})):getHierarchy(get({local, nextParentCategoryInterface})))),
                put({local, depthIndex}, get({local, depthIndex}) + 1),
                case (get({local, depthIndex}) > get(allbinary_java:static_key('CategoryProperties', 'MAXDEPTH'))) of
                    true ->
                    erlang:error({'Exception', "Probably Major Error"});
                    false -> ok
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end;
            false -> ok
        end,
        (get({PathStringBuffer, '$class'})):delete(PathStringBuffer, 0, (get({PathStringBuffer, '$class'})):length(PathStringBuffer)),
        (fun(Target_N67571) -> (get({Target_N67571, '$class'})):append(Target_N67571, (get({This, '$class'})):getValue(This)) end)((get({PathStringBuffer, '$class'})):append(PathStringBuffer, get({AbPathData, 'SEPARATOR'}))),
        Size = (get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            (get({PathStringBuffer, '$class'})):append(PathStringBuffer, (get({List, '$class'})):get(List, Index))
        end, lists:seq(0, Size - 1)),
        (get({PathStringBuffer, '$class'})):append(PathStringBuffer, get({AbPathData, 'SEPARATOR'})),
        case (fun(Target_N67853) -> (get({Target_N67853, '$class'})):contains(Target_N67853, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["path = ", (get({PathStringBuffer, '$class'})):toString(PathStringBuffer)]), This, "getPath");
            false -> ok
        end,
        'AbPath':new((get({PathStringBuffer, '$class'})):toString(PathStringBuffer), get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

getFileName(This) ->
        (((get({This, '$class'})):getValue(This) + get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) + get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'})).

% throws Exception
getWebAppPath(This) ->
        erlang:error({'Exception', "Not Root"}).

setValue(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, category}, Value).

isValid(This) ->
        put({local, returnBoolean}, false),
        case (fun(Target_N68380) -> (get({Target_N68380, '$class'})):isValidRequired(Target_N68380, get({This, category}), 1, get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))) end)('StringValidationUtil':getInstance()) of
            true ->
            put({local, returnBoolean}, true);
            false -> ok
        end,
        get({local, returnBoolean}).

toHashMap(This) ->
        CategoryHashMap = (fun(Target_N68532) -> (get({Target_N68532, '$class'})):createHashMap(Target_N68532) end)('StdUtil':getInstance()),
        (get({CategoryHashMap, '$class'})):put(CategoryHashMap, get({'CategoryData':getInstance(), 'NAME'}), get({This, category})),
        CategoryHashMap.

toVector(This) ->
        CategoryVector = 'BasicArrayListD':new(),
        (get({CategoryVector, '$class'})):add(CategoryVector, get({This, category})),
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

