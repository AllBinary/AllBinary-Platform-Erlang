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
% package org.allbinary.logic.visual.transform.template.customizer.page
% import java.util.HashMap
% import org.allbinary.business.page.PageData
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PageValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.page').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, title, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Validation':'$init'(This),
    init_fields(This),
        put({This, title}, 'TitleValidation':new()).

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    'Validation':'$init'(This),
    init_fields(This),
        Node = 'DomSearchHelper':getNode(get({'TitleData':getInstance(), 'NAME'}), (get({Document, '$class'})):getElementsByTagName(Document, get({'PageData':getInstance(), 'NAME'}))),
        put({This, title}, 'TitleValidation':new(Node))
% unreachable Java constructor overload with the same guards as an earlier clause
.


getFormData(This, HashMap) ->
        put({This, title}, 'TitleValidation':new(HashMap)).

isValid(This) ->
        try
        try
            put({local, valid}, true),
            case (fun(Target_N66656) -> (get({Target_N66656, '$class'})):contains(Target_N66656, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "PageValidation", This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            case (not (fun(Target_N66774) -> (get({Target_N66774, '$class'})):booleanValue(Target_N66774) end)((get({get({This, title}), '$class'})):isValid(get({This, title})))) of
                true ->
                put({local, valid}, false);
                false -> ok
            end,
            case (fun(Target_N66846) -> (get({Target_N66846, '$class'})):contains(Target_N66846, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["PageValidation: ", get({local, valid})]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            throw({'$return', get({local, valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66997) -> (get({Target_N66997, '$class'})):contains(Target_N66997, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            case (not (fun(Target_N67242) -> (get({Target_N67242, '$class'})):booleanValue(Target_N67242) end)((get({get({This, title}), '$class'})):isValid(get({This, title})))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, title}), '$class'})):validationInfo(get({This, title})));
                false -> ok
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67355) -> (get({Target_N67355, '$class'})):contains(Target_N67355, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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

% throws Exception
toXmlNode(This, Document) ->
        Node = (get({Document, '$class'})):createElement(Document, get({'PageData':getInstance(), 'NAME'})),
        (get({Node, '$class'})):appendChild(Node, (get({get({This, title}), '$class'})):toXmlNode(get({This, title}), Document)),
        Node.

