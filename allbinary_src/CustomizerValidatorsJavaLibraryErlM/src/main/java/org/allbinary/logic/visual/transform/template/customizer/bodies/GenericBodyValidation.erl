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
% package org.allbinary.logic.visual.transform.template.customizer.bodies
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
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('GenericBodyValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.bodies').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, body, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, body}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Document, 'HashMap')), '$ctor_N66710'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66326} -> apply(?MODULE, AllBinaryCtor_N66326, [This, Document]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        NodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get({'BodyData':getInstance(), 'NAME'})),
        lists:foreach(fun(Index) ->
            ABodyNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            ABodyValueNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({ABodyNode, '$class'})):getChildNodes(ABodyNode)),
            erlang:put({This, body}, 'DomNodeHelper':getTextNodeValue(ABodyValueNode))
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66710'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, HashMap).


% throws Exception
getFormData(This, HashMap) ->
        erlang:put({This, body}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'BodyData':getInstance(), 'NAME'}))).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66920', isValid}, true),
            case (fun(Target_N66982) -> (erlang:get({Target_N66982, '$class'})):contains(Target_N66982, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):putF(Target_N67041, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N67115) -> (erlang:get({Target_N67115, '$class'})):isValidNotRequired(Target_N67115, erlang:get({This, body}), erlang:get({'BodyData':getInstance(), 'MIN'}), erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))) end)('StringValidationUtil':getInstance())) of
                true ->
                erlang:put({local, ?MODULE, 'N66920', isValid}, false);
                false -> ok
            end,
            case (fun(Target_N67238) -> (erlang:get({Target_N67238, '$class'})):contains(Target_N67238, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67297) -> (erlang:get({Target_N67297, '$class'})):putF(Target_N67297, allbinary_java:string_concat(["BodyValidation: ", erlang:get({local, ?MODULE, 'N66920', isValid})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66920', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):contains(Target_N67389, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67448) -> (erlang:get({Target_N67448, '$class'})):put(Target_N67448, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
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
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Error: Data submitted is < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({'BodyData':getInstance(), 'MIN'}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " or > "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))))
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67817) -> (erlang:get({Target_N67817, '$class'})):contains(Target_N67817, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67876) -> (erlang:get({Target_N67876, '$class'})):put(Target_N67876, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'BodyData':getInstance(), 'NAME'}), erlang:get({This, body})),
        Node.

