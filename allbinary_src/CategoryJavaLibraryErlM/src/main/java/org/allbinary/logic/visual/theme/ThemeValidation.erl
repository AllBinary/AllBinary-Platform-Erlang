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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, CssStyleValidation, CategoryThemePath),
    This.

'$init'(This, TransformInfoInterface, CssStyleValidation, CategoryThemePath) when (is_list(CategoryThemePath) orelse CategoryThemePath =:= undefined) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        PathData = 'AbPathData':getInstance(),
        PathUtil = 'PathUtil':getInstance(),
        erlang:put({This, categoryAbPath}, (erlang:get({PathUtil, '$class'})):removeNameFromPath(PathUtil, CategoryThemePath)),
        erlang:put({This, themeName}, (erlang:get({PathData, '$class'})):getNameFromPath(PathData, CategoryThemePath)),
        erlang:put({This, styleValidationInterface}, CssStyleValidation),
        (erlang:get({This, '$class'})):init(This).

new(TransformInfoInterface, HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, HashMap),
    This.

'$init'(This, TransformInfoInterface, HashMap) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(TransformInfoInterface, 'StoreThemeCategoryInterface') andalso allbinary_java:instance_of(HashMap, 'Node')), '$ctor_N68254'}, {false, undefined}]) of
        {true, AllBinaryCtor_N67460} -> apply(?MODULE, AllBinaryCtor_N67460, [This, TransformInfoInterface, HashMap]);
        false ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        CategoryThemeAbPath = 'AbPath':new((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'ThemeData':getInstance(), 'PATH'})), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        PathData = 'AbPathData':getInstance(),
        PathUtil = 'PathUtil':getInstance(),
        erlang:put({This, categoryAbPath}, (erlang:get({PathUtil, '$class'})):removeNameFromPath(PathUtil, (erlang:get({CategoryThemeAbPath, '$class'})):toString(CategoryThemeAbPath))),
        erlang:put({This, themeName}, (erlang:get({PathData, '$class'})):getNameFromPath(PathData, (erlang:get({CategoryThemeAbPath, '$class'})):toString(CategoryThemeAbPath))),
        case (fun(Target_N67830) -> (erlang:get({Target_N67830, '$class'})):contains(Target_N67830, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "CategoryThemePath: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({CategoryThemeAbPath, '$class'})):toString(CategoryThemeAbPath)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " & CategoryPath: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68038) -> (erlang:get({Target_N68038, '$class'})):toString(Target_N68038) end)(erlang:get({This, categoryAbPath}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " & ThemeName: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, themeName})),
            (fun(Target_N68124) -> (erlang:get({Target_N68124, '$class'})):putF(Target_N68124, "Http Request Constructor", This, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):init(This)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N68254'(This, StoreThemeCategoryInterface, Node) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, (erlang:get({StoreThemeCategoryInterface, '$class'})):getTransformInfoInterface(StoreThemeCategoryInterface)),
        erlang:put({This, categoryAbPath}, (erlang:get({StoreThemeCategoryInterface, '$class'})):getPath(StoreThemeCategoryInterface)),
        ThemeNameNode = 'DomSearchHelper':getNode(erlang:get({'ThemeData':getInstance(), 'NAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        ValueNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({ThemeNameNode, '$class'})):getChildNodes(ThemeNameNode)),
        erlang:put({This, themeName}, 'DomNodeHelper':getTextNodeValue(ValueNode)),
        PreviewImageNameNode = 'DomSearchHelper':getNode(erlang:get({'ThemeData':getInstance(), 'PREVIEW_IMAGE_NAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        PreviewImageNameValueNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({PreviewImageNameNode, '$class'})):getChildNodes(PreviewImageNameNode)),
        erlang:put({This, themePreviewImageName}, 'DomNodeHelper':getTextNodeValue(PreviewImageNameValueNode)),
        erlang:put({This, webAppAbPath}, (erlang:get({StoreThemeCategoryInterface, '$class'})):getWebAppPath(StoreThemeCategoryInterface)),
        (erlang:get({This, '$class'})):init(This, StoreThemeCategoryInterface).


% throws Exception
init(This) ->
        CategoryFactoryInterface = 'StoreThemeCategoryFactory':new((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
        CategoryLoaderInterface = 'CategoryLoaderFactory':getInstance(CategoryFactoryInterface),
        RootStoreThemeCategoryInterface = (erlang:get({CategoryFactoryInterface, '$class'})):getRootInstance(CategoryFactoryInterface),
        (erlang:get({This, '$class'})):init(This, RootStoreThemeCategoryInterface).

% throws Exception
init(This, StoreThemeCategoryInterface) ->
        erlang:put({This, fileAbPath}, 'AbPath':new(allbinary_java:string_concat([(fun(Target_N69151) -> (erlang:get({Target_N69151, '$class'})):toString(Target_N69151) end)((erlang:get({StoreThemeCategoryInterface, '$class'})):getRootFilePath(StoreThemeCategoryInterface)), (fun(Target_N69175) -> (erlang:get({Target_N69175, '$class'})):toString(Target_N69175) end)(erlang:get({This, categoryAbPath}))]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        erlang:put({This, webAppAbPath}, (erlang:get({StoreThemeCategoryInterface, '$class'})):getWebAppPath(StoreThemeCategoryInterface)).

% throws Exception
getTransformInfoInterface(This) ->
        erlang:get({This, transformInfoInterface}).

getName(This) ->
        erlang:get({This, themeName}).

getPreviewImageName(This) ->
        erlang:get({This, themePreviewImageName}).

getPreviewImagePath(This) ->
        allbinary_java:string_concat([(fun(Target_N69468) -> (erlang:get({Target_N69468, '$class'})):toString(Target_N69468) end)(erlang:get({This, webAppAbPath})), (fun(Target_N69487) -> (erlang:get({Target_N69487, '$class'})):toString(Target_N69487) end)(erlang:get({This, categoryAbPath}))]).

getPath(This) ->
        (fun(Target_N69541) -> (erlang:get({Target_N69541, '$class'})):toString(Target_N69541) end)(erlang:get({This, categoryAbPath})).

% throws Exception
getCssStyleValidation(This) ->
        case (erlang:get({This, styleValidationInterface}) =:= undefined) of
            true ->
            CssStyleFileAbPath = 'AbPath':new((fun(Target_N69642) -> (erlang:get({Target_N69642, '$class'})):toString(Target_N69642) end)(erlang:get({This, fileAbPath})), allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, themeName}), erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})]), erlang:get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'})])),
            CryptFileReader = 'CryptFileReader':new(erlang:get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'CategoryData':getInstance(), 'ENCRYPTED_EXTENSION'})),
            Document = 'DomDocumentHelper':create((erlang:get({CryptFileReader, '$class'})):get(CryptFileReader, CssStyleFileAbPath)),
            erlang:put({This, styleValidationInterface}, 'CssStyleValidation':new(Document));
            false -> ok
        end,
        erlang:get({This, styleValidationInterface}).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N70021', isValid}, true),
            case (fun(Target_N70083) -> (erlang:get({Target_N70083, '$class'})):contains(Target_N70083, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70142) -> (erlang:get({Target_N70142, '$class'})):putF(Target_N70142, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N70216) -> (erlang:get({Target_N70216, '$class'})):isValidRequired(Target_N70216, (fun(Target_N70241) -> (erlang:get({Target_N70241, '$class'})):toString(Target_N70241) end)(erlang:get({This, categoryAbPath})), erlang:get(allbinary_java:static_key('AbSqlData', 'MINSTRING')), erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))) end)('StringValidationUtil':getInstance())) of
                true ->
                erlang:put({local, ?MODULE, 'N70021', isValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N70343) -> (erlang:get({Target_N70343, '$class'})):isValidRequired(Target_N70343, erlang:get({This, themeName}), erlang:get(allbinary_java:static_key('AbSqlData', 'MINSTRING')), erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))) end)('StringValidationUtil':getInstance())) of
                true ->
                erlang:put({local, ?MODULE, 'N70021', isValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N70462) -> (erlang:get({Target_N70462, '$class'})):booleanValue(Target_N70462) end)((fun(Target_N70469) -> (erlang:get({Target_N70469, '$class'})):isValid(Target_N70469) end)((erlang:get({This, '$class'})):getCssStyleValidation(This)))) of
                true ->
                erlang:put({local, ?MODULE, 'N70021', isValid}, false);
                false -> ok
            end,
            case (fun(Target_N70534) -> (erlang:get({Target_N70534, '$class'})):contains(Target_N70534, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70593) -> (erlang:get({Target_N70593, '$class'})):putF(Target_N70593, allbinary_java:string_concat(["End: ", erlang:get({local, ?MODULE, 'N70021', isValid})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N70021', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70685) -> (erlang:get({Target_N70685, '$class'})):contains(Target_N70685, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70744) -> (erlang:get({Target_N70744, '$class'})):put(Target_N70744, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Theme Validation Error"),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70985) -> (erlang:get({Target_N70985, '$class'})):contains(Target_N70985, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71044) -> (erlang:get({Target_N71044, '$class'})):put(Target_N71044, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        (erlang:get({This, '$class'})):getName(This).

toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getPath(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getPreviewImageName(This)),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getPreviewImagePath(This)),
        Vector.

toHashMap(This) ->
        ThemeData = 'ThemeData':getInstance(),
        HashMap = (fun(Target_N71571) -> (erlang:get({Target_N71571, '$class'})):createHashMap(Target_N71571) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({ThemeData, 'NAME'}), (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({ThemeData, 'PATH'}), (erlang:get({This, '$class'})):getPath(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({ThemeData, 'PREVIEW_IMAGE_NAME'}), (erlang:get({This, '$class'})):getPreviewImageName(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({ThemeData, 'PREVIEW_IMAGE_PATH'}), (erlang:get({This, '$class'})):getPreviewImagePath(This)),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'ThemeData':getInstance(), 'NAME'}), (erlang:get({This, '$class'})):toHashMap(This)),
        DomNodeInterface = (erlang:get({This, '$class'})):getCssStyleValidation(This),
        (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document)),
        Node.

