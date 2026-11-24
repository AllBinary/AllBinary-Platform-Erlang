%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 leIIgal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.logic.visual.transform.template.customizer.bodies.title
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlData
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TitleBodyValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.bodies.title').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, body, undefined),
    allbinary_java:init_field(This, titleValidation, undefined),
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
        case (fun(Target_N66466) -> (get({Target_N66466, '$class'})):contains(Target_N66466, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        StringUtil = 'StringUtil':getInstance(),
        put({This, body}, get({StringUtil, 'EMPTY_STRING'})),
        put({This, titleValidation}, 'TitleNotRequiredValidation':new()).

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    'Validation':'$init'(This),
    init_fields(This),
        case (fun(Target_N66735) -> (get({Target_N66735, '$class'})):contains(Target_N66735, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'CONSTRUCTOR'}), This, "Constructor(document)");
            false -> ok
        end,
        NodeList = (get({Document, '$class'})):getElementsByTagName(Document, get({'BodyData':getInstance(), 'NAME'})),
        lists:foreach(fun(Index) ->
            ABodyNode = (get({NodeList, '$class'})):item(NodeList, Index),
            ABodyValueNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('DomData', 'VALUE')), (get({ABodyNode, '$class'})):getChildNodes(ABodyNode)),
            put({This, body}, 'DomNodeHelper':getTextNodeValue(ABodyValueNode)),
            TitleNode = 'DomSearchHelper':getNode(get({'TitleData':getInstance(), 'NAME'}), (get({ABodyNode, '$class'})):getChildNodes(ABodyNode)),
            put({This, titleValidation}, 'TitleNotRequiredValidation':new(TitleNode)),
            case (Index > 1) of
                true ->
                case (fun(Target_N67260) -> (get({Target_N67260, '$class'})):contains(Target_N67260, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "To Many Body Nodes", This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, (get({NodeList, '$class'})):getLength(NodeList) - 1))
% unreachable Java constructor overload with the same guards as an earlier clause
.


% throws Exception
getFormData(This, HashMap) ->
        put({This, body}, (get({HashMap, '$class'})):get(HashMap, get({'BodyData':getInstance(), 'NAME'}))),
        put({This, titleValidation}, 'TitleNotRequiredValidation':new(HashMap)).

isValid(This) ->
        try
        try
            put({local, isValid}, true),
            case (fun(Target_N67922) -> (get({Target_N67922, '$class'})):contains(Target_N67922, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "TitleBodyValidation", This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            case (not (fun(Target_N68040) -> (get({Target_N68040, '$class'})):isValidNotRequired(Target_N68040, get({This, body}), get({'BodyData':getInstance(), 'MIN'}), get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))) end)('StringValidationUtil':getInstance())) of
                true ->
                put({local, isValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N68167) -> (get({Target_N68167, '$class'})):booleanValue(Target_N68167) end)((get({get({This, titleValidation}), '$class'})):isValid(get({This, titleValidation})))) of
                true ->
                put({local, isValid}, false);
                false -> ok
            end,
            case (fun(Target_N68239) -> (get({Target_N68239, '$class'})):contains(Target_N68239, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["TitleBodyValidation: ", get({local, isValid})]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            throw({'$return', get({local, isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68390) -> (get({Target_N68390, '$class'})):contains(Target_N68390, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            begin
                (get({StringBuffer, '$class'})):append(StringBuffer, "Error: Data submitted is < "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get({'BodyData':getInstance(), 'MIN'}))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " or > "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))))
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68818) -> (get({Target_N68818, '$class'})):contains(Target_N68818, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
        case (fun(Target_N69079) -> (get({Target_N69079, '$class'})):contains(Target_N69079, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Title Body: ", get({This, body})]), This, "toXmlNode(document)");
            false -> ok
        end,
        Node = 'ModDomHelper':createNameValueNodes(Document, get({'BodyData':getInstance(), 'NAME'}), get({This, body})),
        (get({Node, '$class'})):appendChild(Node, (get({get({This, titleValidation}), '$class'})):toXmlNode(get({This, titleValidation}), Document)),
        Node.

