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
% package org.allbinary.logic.visual.theme
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.category.CategoryData
% import org.allbinary.business.category.CategoryFactoryInterface
% import org.allbinary.business.category.store.theme.StoreThemeCategoryFactory
% import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface
% import org.allbinary.data.tree.category.CategoryLoaderFactory
% import org.allbinary.data.tree.category.CategoryLoaderInterface
% import org.allbinary.data.tree.dom.DomData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlData
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.control.validate.ValidationInterface
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.io.path.PathUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ThemeValidation').
-allbinary_package('org.allbinary.logic.visual.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ThemeInterface
% implements ValidationInterface
% implements DomNodeInterface
% implements CompositeTransformInfoInterface
-allbinary_implements(['ThemeInterface', 'ValidationInterface', 'DomNodeInterface', 'CompositeTransformInfoInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    allbinary_java:init_field(This, styleValidationInterface, undefined),
    allbinary_java:init_field(This, themeName, undefined),
    allbinary_java:init_field(This, themePreviewImageName, undefined),
    allbinary_java:init_field(This, webAppAbPath, undefined),
    allbinary_java:init_field(This, categoryAbPath, undefined),
    allbinary_java:init_field(This, fileAbPath, undefined),
    ok.


new(TransformInfoInterface, CssStyleValidation, CategoryThemePath) when (is_list(CategoryThemePath) orelse CategoryThemePath =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, CssStyleValidation, CategoryThemePath),
    This.

'$init'(This, TransformInfoInterface, CssStyleValidation, CategoryThemePath) when (is_list(CategoryThemePath) orelse CategoryThemePath =:= undefined) ->
    init_fields(This),
        put({This, transformInfoInterface}, TransformInfoInterface),
        PathData = 'AbPathData':getInstance(),
        PathUtil = 'PathUtil':getInstance(),
        put({This, categoryAbPath}, (get({PathUtil, '$class'})):removeNameFromPath(PathUtil, CategoryThemePath)),
        put({This, themeName}, (get({PathData, '$class'})):getNameFromPath(PathData, CategoryThemePath)),
        put({This, styleValidationInterface}, CssStyleValidation),
        (get({This, '$class'})):init(This).

new(TransformInfoInterface, HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, HashMap),
    This.

'$init'(This, TransformInfoInterface, HashMap) ->
    init_fields(This),
        put({This, transformInfoInterface}, TransformInfoInterface),
        CategoryThemeAbPath = 'AbPath':new((get({HashMap, '$class'})):get(HashMap, get({'ThemeData':getInstance(), 'PATH'})), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        PathData = 'AbPathData':getInstance(),
        PathUtil = 'PathUtil':getInstance(),
        put({This, categoryAbPath}, (get({PathUtil, '$class'})):removeNameFromPath(PathUtil, (get({CategoryThemeAbPath, '$class'})):toString(CategoryThemeAbPath))),
        put({This, themeName}, (get({PathData, '$class'})):getNameFromPath(PathData, (get({CategoryThemeAbPath, '$class'})):toString(CategoryThemeAbPath))),
        case (fun(Target_N67830) -> (get({Target_N67830, '$class'})):contains(Target_N67830, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "CategoryThemePath: "),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({CategoryThemeAbPath, '$class'})):toString(CategoryThemeAbPath)),
            (get({StringBuffer, '$class'})):append(StringBuffer, " & CategoryPath: "),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, categoryAbPath}), '$class'})):toString(get({This, categoryAbPath}))),
            (get({StringBuffer, '$class'})):append(StringBuffer, " & ThemeName: "),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({This, themeName})),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Http Request Constructor", This, (get({StringBuffer, '$class'})):toString(StringBuffer));
            false -> ok
        end,
        (get({This, '$class'})):init(This)
% unreachable Java constructor overload with the same guards as an earlier clause
.


% throws Exception
init(This) ->
        CategoryFactoryInterface = 'StoreThemeCategoryFactory':new((get({This, '$class'})):getTransformInfoInterface(This)),
        CategoryLoaderInterface = 'CategoryLoaderFactory':getInstance(CategoryFactoryInterface),
        RootStoreThemeCategoryInterface = (get({CategoryFactoryInterface, '$class'})):getRootInstance(CategoryFactoryInterface),
        (get({This, '$class'})):init(This, RootStoreThemeCategoryInterface).

% throws Exception
init(This, StoreThemeCategoryInterface) ->
        put({This, fileAbPath}, 'AbPath':new(allbinary_java:string_concat([(fun(Target_N69151) -> (get({Target_N69151, '$class'})):toString(Target_N69151) end)((get({StoreThemeCategoryInterface, '$class'})):getRootFilePath(StoreThemeCategoryInterface)), (get({get({This, categoryAbPath}), '$class'})):toString(get({This, categoryAbPath}))]), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        put({This, webAppAbPath}, (get({StoreThemeCategoryInterface, '$class'})):getWebAppPath(StoreThemeCategoryInterface)).

% throws Exception
getTransformInfoInterface(This) ->
        get({This, transformInfoInterface}).

getName(This) ->
        get({This, themeName}).

getPreviewImageName(This) ->
        get({This, themePreviewImageName}).

getPreviewImagePath(This) ->
        allbinary_java:string_concat([(get({get({This, webAppAbPath}), '$class'})):toString(get({This, webAppAbPath})), (get({get({This, categoryAbPath}), '$class'})):toString(get({This, categoryAbPath}))]).

getPath(This) ->
        (get({get({This, categoryAbPath}), '$class'})):toString(get({This, categoryAbPath})).

% throws Exception
getCssStyleValidation(This) ->
        case (get({This, styleValidationInterface}) =:= undefined) of
            true ->
            CssStyleFileAbPath = 'AbPath':new((get({get({This, fileAbPath}), '$class'})):toString(get({This, fileAbPath})), allbinary_java:string_concat([allbinary_java:string_concat([get({This, themeName}), get({'AbPathData':getInstance(), 'EXTENSION_SEP'})]), get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'})])),
            CryptFileReader = 'CryptFileReader':new(get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'}), get({'CategoryData':getInstance(), 'ENCRYPTED_EXTENSION'})),
            Document = 'DomDocumentHelper':create((get({CryptFileReader, '$class'})):get(CryptFileReader, CssStyleFileAbPath)),
            put({This, styleValidationInterface}, 'CssStyleValidation':new(Document));
            false -> ok
        end,
        get({This, styleValidationInterface}).

isValid(This) ->
        try
        try
            put({local, isValid}, true),
            case (fun(Target_N70083) -> (get({Target_N70083, '$class'})):contains(Target_N70083, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            case (not (fun(Target_N70216) -> (get({Target_N70216, '$class'})):isValidRequired(Target_N70216, (get({get({This, categoryAbPath}), '$class'})):toString(get({This, categoryAbPath})), get(allbinary_java:static_key('AbSqlData', 'MINSTRING')), get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))) end)('StringValidationUtil':getInstance())) of
                true ->
                put({local, isValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N70343) -> (get({Target_N70343, '$class'})):isValidRequired(Target_N70343, get({This, themeName}), get(allbinary_java:static_key('AbSqlData', 'MINSTRING')), get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))) end)('StringValidationUtil':getInstance())) of
                true ->
                put({local, isValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N70462) -> (get({Target_N70462, '$class'})):booleanValue(Target_N70462) end)((fun(Target_N70469) -> (get({Target_N70469, '$class'})):isValid(Target_N70469) end)((get({This, '$class'})):getCssStyleValidation(This)))) of
                true ->
                put({local, isValid}, false);
                false -> ok
            end,
            case (fun(Target_N70534) -> (get({Target_N70534, '$class'})):contains(Target_N70534, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["End: ", get({local, isValid})]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            throw({'$return', get({local, isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70685) -> (get({Target_N70685, '$class'})):contains(Target_N70685, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Theme Validation Error"),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70985) -> (get({Target_N70985, '$class'})):contains(Target_N70985, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

getKey(This) ->
        (get({This, '$class'})):getName(This).

toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (get({Vector, '$class'})):add(Vector, (get({This, '$class'})):getName(This)),
        (get({Vector, '$class'})):add(Vector, (get({This, '$class'})):getPath(This)),
        (get({Vector, '$class'})):add(Vector, (get({This, '$class'})):getPreviewImageName(This)),
        (get({Vector, '$class'})):add(Vector, (get({This, '$class'})):getPreviewImagePath(This)),
        Vector.

toHashMap(This) ->
        ThemeData = 'ThemeData':getInstance(),
        HashMap = (fun(Target_N71571) -> (get({Target_N71571, '$class'})):createHashMap(Target_N71571) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get({ThemeData, 'NAME'}), (get({This, '$class'})):getName(This)),
        (get({HashMap, '$class'})):put(HashMap, get({ThemeData, 'PATH'}), (get({This, '$class'})):getPath(This)),
        (get({HashMap, '$class'})):put(HashMap, get({ThemeData, 'PREVIEW_IMAGE_NAME'}), (get({This, '$class'})):getPreviewImageName(This)),
        (get({HashMap, '$class'})):put(HashMap, get({ThemeData, 'PREVIEW_IMAGE_PATH'}), (get({This, '$class'})):getPreviewImagePath(This)),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createNameValueNodes(Document, get({'ThemeData':getInstance(), 'NAME'}), (get({This, '$class'})):toHashMap(This)),
        DomNodeInterface = (get({This, '$class'})):getCssStyleValidation(This),
        (get({Node, '$class'})):appendChild(Node, (get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document)),
        Node.

