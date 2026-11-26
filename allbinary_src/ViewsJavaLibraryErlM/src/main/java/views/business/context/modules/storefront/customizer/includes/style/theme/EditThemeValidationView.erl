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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'ThemeCustomizerView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66394', isValid}, true),
            CategoryFactoryInterface = 'StoreThemeCategoryFactory':new((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
            CategoryLoaderInterface = 'CategoryLoaderFactory':getInstance(CategoryFactoryInterface),
            RootStoreThemeCategoryInterface = (erlang:get({CategoryFactoryInterface, '$class'})):getRootInstance(CategoryFactoryInterface),
            StoreThemeCategoryInterface = (erlang:get({CategoryLoaderInterface, '$class'})):getAll(CategoryLoaderInterface, RootStoreThemeCategoryInterface),
            erlang:put({This, validationInterface}, 'StoreThemeCategoryPathValidationView':new(StoreThemeCategoryInterface)),
            erlang:put({local, ?MODULE, 'N66394', isValid}, (fun(Target_N66767) -> (erlang:get({Target_N66767, '$class'})):isValid(Target_N66767) end)(erlang:get({This, validationInterface}))),
            DomNodeInterface = erlang:get({This, validationInterface}),
            Document = 'DomDocumentHelper':create(),
            (erlang:get({Document, '$class'})):appendChild(Document, (erlang:get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document)),
            DocumentString = 'XmlDocumentHelper':toString(Document),
            case (fun(Target_N66992) -> (erlang:get({Target_N66992, '$class'})):contains(Target_N66992, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67051) -> (erlang:get({Target_N67051, '$class'})):putF(Target_N67051, allbinary_java:string_concat(["Setting Data: ", DocumentString]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N67119) -> (erlang:get({Target_N67119, '$class'})):setData(Target_N67119, DocumentString) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
            throw({'$return', erlang:get({local, ?MODULE, 'N66394', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67177) -> (erlang:get({Target_N67177, '$class'})):contains(Target_N67177, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):put(Target_N67236, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67435) -> (erlang:get({Target_N67435, '$class'})):validationInfo(Target_N67435) end)(erlang:get({This, validationInterface}))),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67492) -> (erlang:get({Target_N67492, '$class'})):contains(Target_N67492, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):put(Target_N67551, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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

