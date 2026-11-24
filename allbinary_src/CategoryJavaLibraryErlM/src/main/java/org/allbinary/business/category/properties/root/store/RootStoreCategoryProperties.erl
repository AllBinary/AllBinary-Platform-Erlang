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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, pathData}, 'AbPathData':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        put({This, transformInfoInterface}, TransformInfoInterface),
        put({This, abPath}, 'AbPath':createAbPath()),
        put({This, category}, get({'CategoryData':getInstance(), 'ROOTCATEGORY'})),
        put({This, isRealRoot}, true),
        (get({This, '$class'})):initPath(This),
        (get({This, '$class'})):log(This).

new(TransformInfoInterface, CategoryAbPath) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, CategoryAbPath),
    This.

'$init'(This, TransformInfoInterface, CategoryAbPath) ->
    init_fields(This),
        put({This, transformInfoInterface}, TransformInfoInterface),
        put({This, abPath}, CategoryAbPath),
        put({This, category}, (get({get({This, pathData}), '$class'})):getNameFromPath(get({This, pathData}), (get({CategoryAbPath, '$class'})):toString(CategoryAbPath))),
        case (fun(Target_N67058) -> (get({Target_N67058, '$class'})):isEmpty(Target_N67058, get({This, category})) end)('StringValidationUtil':getInstance()) of
            true ->
            put({This, isRealRoot}, true),
            put({This, category}, get({'CategoryData':getInstance(), 'ROOTCATEGORY'}));
            false -> ok
        end,
        (get({This, '$class'})):initPath(This),
        (get({This, '$class'})):log(This)
% unreachable Java constructor overload with the same guards as an earlier clause

% unreachable Java constructor overload with the same guards as an earlier clause
.



% throws Exception
initPath(This) ->
        TransformInfoHttpStoreInterface = get({This, transformInfoInterface}),
        StoreFrontInterface = 'StoreFrontFactory':getInstance((get({TransformInfoHttpStoreInterface, '$class'})):getStoreName(TransformInfoHttpStoreInterface)),
        PostPath = ((get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface) + (get({StoreFrontInterface, '$class'})):getCategoryPath(StoreFrontInterface)),
        HttpServletRequest = (fun(Target_N68425) -> (get({Target_N68425, '$class'})):getRequest(Target_N68425) end)((get({TransformInfoHttpStoreInterface, '$class'})):getPageContext(TransformInfoHttpStoreInterface)),
        put({This, webAppAbPath}, 'AbPath':new(allbinary_java:string_concat([(get({HttpServletRequest, '$class'})):getContextPath(HttpServletRequest), PostPath]), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        (get({This, '$class'})):setRootFilePath(This, 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getMainPath(), PostPath]), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

isRealRoot(This) ->
        get({This, isRealRoot}).

isRoot(This) ->
        true.

getKey(This) ->
        (get({This, '$class'})):getValue(This).

setPath(This, Path) ->
        put({This, abPath}, Path).

setRootFilePath(This, Value) ->
        put({This, fileAbPath}, Value).

getRootFilePath(This) ->
        get({This, fileAbPath}).

getValue(This) ->
        get({This, category}).

% throws Exception
getWebAppPath(This) ->
        get({This, webAppAbPath}).

getPath(This, CategoryHierarchyInterface) ->
        get({This, abPath}).

getFileName(This) ->
        (((get({This, '$class'})):getValue(This) + get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) + get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'})).

setValue(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, category}, Value).

isValid(This) ->
        true.

toHashMap(This) ->
        CategoryHashMap = (fun(Target_N69428) -> (get({Target_N69428, '$class'})):createHashMap(Target_N69428) end)('StdUtil':getInstance()),
        (get({CategoryHashMap, '$class'})):put(CategoryHashMap, get({'CategoryData':getInstance(), 'NAME'}), (get({This, '$class'})):getValue(This)),
        CategoryHashMap.

toVector(This) ->
        CategoryVector = 'BasicArrayListD':new(),
        (get({CategoryVector, '$class'})):add(CategoryVector, (get({This, '$class'})):getValue(This)),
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
        case (fun(Target_N69858) -> (get({Target_N69858, '$class'})):contains(Target_N69858, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N69937) -> (get({Target_N69937, '$class'})):toString(Target_N69937) end)((fun(Target_N69944) -> (get({Target_N69944, '$class'})):append(Target_N69944, get({This, category})) end)((fun(Target_N69951) -> (get({Target_N69951, '$class'})):append(Target_N69951, "\ncategory = ") end)((fun(Target_N69958) -> (get({Target_N69958, '$class'})):append(Target_N69958, (get({get({This, abPath}), '$class'})):toString(get({This, abPath}))) end)((fun(Target_N69965) -> (get({Target_N69965, '$class'})):append(Target_N69965, "\npath = ") end)((fun(Target_N69972) -> (get({Target_N69972, '$class'})):append(Target_N69972, (get({get({This, fileAbPath}), '$class'})):toString(get({This, fileAbPath}))) end)((fun(Target_N69979) -> (get({Target_N69979, '$class'})):append(Target_N69979, "filePath = ") end)('StringMaker':new()))))))), This, "log()");
            false -> ok
        end.

