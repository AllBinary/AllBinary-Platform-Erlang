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
% package org.allbinary.business.category.properties.root.store
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.category.CategoryData
% import org.allbinary.business.category.CategoryUtil
% import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface
% import org.allbinary.business.category.properties.CategoryPropertiesInterface
% import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('RootStoreCategoryProperties').
-allbinary_package('org.allbinary.business.category.properties.root.store').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RootCategoryPropertiesInterface
% implements CategoryPropertiesInterface
-allbinary_implements(['RootCategoryPropertiesInterface', 'CategoryPropertiesInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, pathData}, 'AbPathData':getInstance()),
    allbinary_java:init_field(This, fileAbPath, undefined),
    allbinary_java:init_field(This, abPath, undefined),
    allbinary_java:init_field(This, category, undefined),
    allbinary_java:init_field(This, isRealRoot, false),
    allbinary_java:init_field(This, webAppAbPath, undefined),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, abPath}, 'AbPath':createAbPath()),
        erlang:put({This, category}, erlang:get({'CategoryData':getInstance(), 'ROOTCATEGORY'})),
        erlang:put({This, isRealRoot}, true),
        (erlang:get({This, '$class'})):initPath(This),
        (erlang:get({This, '$class'})):log(This).

new(TransformInfoInterface, CategoryAbPath) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, CategoryAbPath),
    This.

'$init'(This, TransformInfoInterface, CategoryAbPath) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(CategoryAbPath, 'Node')), '$ctor_N67282'}, {(allbinary_java:instance_of(CategoryAbPath, 'HashMap')), '$ctor_N67719'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66933} -> apply(?MODULE, AllBinaryCtor_N66933, [This, TransformInfoInterface, CategoryAbPath]);
        false ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, abPath}, CategoryAbPath),
        erlang:put({This, category}, (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):getNameFromPath(Target_N67015, (erlang:get({CategoryAbPath, '$class'})):toString(CategoryAbPath)) end)(erlang:get({This, pathData}))),
        case (fun(Target_N67058) -> (erlang:get({Target_N67058, '$class'})):isEmpty(Target_N67058, erlang:get({This, category})) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:put({This, isRealRoot}, true),
            erlang:put({This, category}, erlang:get({'CategoryData':getInstance(), 'ROOTCATEGORY'}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):initPath(This),
        (erlang:get({This, '$class'})):log(This)
    end
% no separate public constructor clause for guards already emitted

% no separate public constructor clause for guards already emitted
.

'$ctor_N67282'(This, TransformInfoInterface, Node) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        CategoryPath = 'CategoryUtil':getNameFromNode(Node),
        erlang:put({This, abPath}, 'AbPath':new(CategoryPath, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        erlang:put({This, category}, (fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):getNameFromPath(Target_N67464, CategoryPath) end)(erlang:get({This, pathData}))),
        case (fun(Target_N67499) -> (erlang:get({Target_N67499, '$class'})):isEmpty(Target_N67499, erlang:get({This, category})) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:put({This, isRealRoot}, true),
            erlang:put({This, category}, erlang:get({'CategoryData':getInstance(), 'ROOTCATEGORY'}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):initPath(This),
        (erlang:get({This, '$class'})):log(This).

'$ctor_N67719'(This, TransformInfoInterface, CategoryPropertiesHashMap) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        CategoryPath = allbinary_java:to_string((erlang:get({CategoryPropertiesHashMap, '$class'})):get(CategoryPropertiesHashMap, erlang:get({'CategoryData':getInstance(), 'NAME'}))),
        erlang:put({This, abPath}, 'AbPath':new(CategoryPath, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        erlang:put({This, category}, (fun(Target_N67944) -> (erlang:get({Target_N67944, '$class'})):getNameFromPath(Target_N67944, CategoryPath) end)(erlang:get({This, pathData}))),
        case (fun(Target_N67979) -> (erlang:get({Target_N67979, '$class'})):isEmpty(Target_N67979, erlang:get({This, category})) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:put({This, isRealRoot}, true),
            erlang:put({This, category}, erlang:get({'CategoryData':getInstance(), 'ROOTCATEGORY'}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):initPath(This),
        (erlang:get({This, '$class'})):log(This).



% throws Exception
initPath(This) ->
        TransformInfoHttpStoreInterface = erlang:get({This, transformInfoInterface}),
        StoreFrontInterface = 'StoreFrontFactory':getInstance((erlang:get({TransformInfoHttpStoreInterface, '$class'})):getStoreName(TransformInfoHttpStoreInterface)),
        PostPath = ((erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface) + (erlang:get({StoreFrontInterface, '$class'})):getCategoryPath(StoreFrontInterface)),
        HttpServletRequest = (fun(Target_N68425) -> (erlang:get({Target_N68425, '$class'})):getRequest(Target_N68425) end)((erlang:get({TransformInfoHttpStoreInterface, '$class'})):getPageContext(TransformInfoHttpStoreInterface)),
        erlang:put({This, webAppAbPath}, 'AbPath':new(allbinary_java:string_concat([(erlang:get({HttpServletRequest, '$class'})):getContextPath(HttpServletRequest), PostPath]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        (erlang:get({This, '$class'})):setRootFilePath(This, 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getMainPath(), PostPath]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

isRealRoot(This) ->
        erlang:get({This, isRealRoot}).

isRoot(This) ->
        true.

getKey(This) ->
        (erlang:get({This, '$class'})):getValue(This).

setPath(This, Path) ->
        erlang:put({This, abPath}, Path).

setRootFilePath(This, Value) ->
        erlang:put({This, fileAbPath}, Value).

getRootFilePath(This) ->
        erlang:get({This, fileAbPath}).

getValue(This) ->
        erlang:get({This, category}).

% throws Exception
getWebAppPath(This) ->
        erlang:get({This, webAppAbPath}).

getPath(This, CategoryHierarchyInterface) ->
        erlang:get({This, abPath}).

getFileName(This) ->
        (((erlang:get({This, '$class'})):getValue(This) + erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) + erlang:get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'})).

setValue(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, category}, Value).

isValid(This) ->
        true.

toHashMap(This) ->
        CategoryHashMap = (fun(Target_N69428) -> (erlang:get({Target_N69428, '$class'})):createHashMap(Target_N69428) end)('StdUtil':getInstance()),
        (erlang:get({CategoryHashMap, '$class'})):put(CategoryHashMap, erlang:get({'CategoryData':getInstance(), 'NAME'}), (erlang:get({This, '$class'})):getValue(This)),
        CategoryHashMap.

toVector(This) ->
        CategoryVector = 'BasicArrayListD':new(),
        (erlang:get({CategoryVector, '$class'})):add(CategoryVector, (erlang:get({This, '$class'})):getValue(This)),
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

log(This) ->
        case (fun(Target_N69858) -> (erlang:get({Target_N69858, '$class'})):contains(Target_N69858, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69917) -> (erlang:get({Target_N69917, '$class'})):putF(Target_N69917, (fun(Target_N69937) -> (erlang:get({Target_N69937, '$class'})):toString(Target_N69937) end)((fun(Target_N69944) -> (erlang:get({Target_N69944, '$class'})):append(Target_N69944, erlang:get({This, category})) end)((fun(Target_N69951) -> (erlang:get({Target_N69951, '$class'})):append(Target_N69951, "\ncategory = ") end)((fun(Target_N69958) -> (erlang:get({Target_N69958, '$class'})):append(Target_N69958, (fun(Target_N70039) -> (erlang:get({Target_N70039, '$class'})):toString(Target_N70039) end)(erlang:get({This, abPath}))) end)((fun(Target_N69965) -> (erlang:get({Target_N69965, '$class'})):append(Target_N69965, "\npath = ") end)((fun(Target_N69972) -> (erlang:get({Target_N69972, '$class'})):append(Target_N69972, (fun(Target_N70008) -> (erlang:get({Target_N70008, '$class'})):toString(Target_N70008) end)(erlang:get({This, fileAbPath}))) end)((fun(Target_N69979) -> (erlang:get({Target_N69979, '$class'})):append(Target_N69979, "filePath = ") end)('StringMaker':new()))))))), This, "log()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

