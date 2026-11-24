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
% package views.business.context.modules.storefront.customizer.includes.style.theme
% import org.allbinary.business.category.CategoryFactoryInterface
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.business.category.store.theme.StoreThemeCategoryFactory
% import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface
% import org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView
% import org.allbinary.data.tree.category.CategoryLoaderFactory
% import org.allbinary.data.tree.category.CategoryLoaderInterface
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EditThemeValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.includes.style.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['ThemeCustomizerView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ThemeCustomizerView', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'ThemeCustomizerView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            put({local, isValid}, true),
            CategoryFactoryInterface = 'StoreThemeCategoryFactory':new((get({This, '$class'})):getTransformInfoInterface(This)),
            CategoryLoaderInterface = 'CategoryLoaderFactory':getInstance(CategoryFactoryInterface),
            RootStoreThemeCategoryInterface = (get({CategoryFactoryInterface, '$class'})):getRootInstance(CategoryFactoryInterface),
            StoreThemeCategoryInterface = (get({CategoryLoaderInterface, '$class'})):getAll(CategoryLoaderInterface, RootStoreThemeCategoryInterface),
            put({This, validationInterface}, 'StoreThemeCategoryPathValidationView':new(StoreThemeCategoryInterface)),
            put({local, isValid}, (get({get({This, validationInterface}), '$class'})):isValid(get({This, validationInterface}))),
            DomNodeInterface = get({This, validationInterface}),
            Document = 'DomDocumentHelper':create(),
            (get({Document, '$class'})):appendChild(Document, (get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document)),
            DocumentString = 'XmlDocumentHelper':toString(Document),
            case (fun(Target_N66992) -> (get({Target_N66992, '$class'})):contains(Target_N66992, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Setting Data: ", DocumentString]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
                false -> ok
            end,
            (fun(Target_N67119) -> (get({Target_N67119, '$class'})):setData(Target_N67119, DocumentString) end)((get({This, '$class'})):getTransformInfoInterface(This)),
            throw({'$return', get({local, isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67177) -> (get({Target_N67177, '$class'})):contains(Target_N67177, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, validationInterface}), '$class'})):validationInfo(get({This, validationInterface}))),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67492) -> (get({Target_N67492, '$class'})):contains(Target_N67492, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'ThemeCustomizerView':getTransformInfoInterface(This).

