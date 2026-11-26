%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% II
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.logic.visual.transform.template.customizer.includes.meta
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory
% import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData
% import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetasData
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('MetasValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.includes.meta').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, metaValidationVector, undefined),
    ok.


new(StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreName),
    This;
new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName)),
        erlang:put({This, metaValidationVector}, 'BasicArrayListD':new()),
        ContentValue = allbinary_java:string_concat([(fun(Target_N66447) -> (erlang:get({Target_N66447, '$class'})):getName(Target_N66447) end)(erlang:get({This, storeFrontInterface})), " E-Commerce Site"]),
        KeywordsMetaValidation = 'MetaValidation':new(erlang:get({'HtmlMetaAttributeDataFactory':getInstance(), 'NAME'}), "Keywords", erlang:get({'HtmlMetaAttributeValuesData':getInstance(), 'KEYWORDS'}), ContentValue),
        AbstractMetaValidation = 'MetaValidation':new(erlang:get({'HtmlMetaAttributeDataFactory':getInstance(), 'NAME'}), "Abstract", erlang:get({'HtmlMetaAttributeValuesData':getInstance(), 'ABSTRACT'}), ContentValue),
        DescriptionMetaValidation = 'MetaValidation':new(erlang:get({'HtmlMetaAttributeDataFactory':getInstance(), 'NAME'}), "Description", erlang:get({'HtmlMetaAttributeValuesData':getInstance(), 'DESCRIPTION'}), ContentValue),
        (fun(Target_N66796) -> (erlang:get({Target_N66796, '$class'})):add(Target_N66796, KeywordsMetaValidation) end)(erlang:get({This, metaValidationVector})),
        (fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):add(Target_N66830, AbstractMetaValidation) end)(erlang:get({This, metaValidationVector})),
        (fun(Target_N66864) -> (erlang:get({Target_N66864, '$class'})):add(Target_N66864, DescriptionMetaValidation) end)(erlang:get({This, metaValidationVector}));
'$init'(This, Document) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:error({'Exception', erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'})}).


isValid(This) ->
        try
        try
            Valid = true,
            throw({'$return', Valid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67123) -> (erlang:get({Target_N67123, '$class'})):contains(Target_N67123, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67182) -> (erlang:get({Target_N67182, '$class'})):put(Target_N67182, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):contains(Target_N67404, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67463) -> (erlang:get({Target_N67463, '$class'})):put(Target_N67463, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'HtmlMetasData':getInstance(), 'NAME'})),
        MetaArray = (fun(Target_N67746) -> (erlang:get({Target_N67746, '$class'})):toArrayType(Target_N67746, array:new((fun(Target_N67782) -> (erlang:get({Target_N67782, '$class'})):size(Target_N67782) end)(erlang:get({This, metaValidationVector})), {default, undefined})) end)(erlang:get({This, metaValidationVector})),
        Size = array:size(MetaArray),
        lists:foreach(fun(I) ->
            MetaValidation = array:get(I, MetaArray),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({MetaValidation, '$class'})):toXmlNode(MetaValidation, Document))
        end, lists:seq(0, Size - 1)),
        Node.

