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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, body, undefined),
    allbinary_java:init_field(This, titleValidation, undefined),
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
        case (fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):contains(Target_N66466, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66525) -> (erlang:get({Target_N66525, '$class'})):putF(Target_N66525, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({This, body}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        erlang:put({This, titleValidation}, 'TitleNotRequiredValidation':new()).

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Document, 'HashMap')), '$ctor_N67493'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66724} -> apply(?MODULE, AllBinaryCtor_N66724, [This, Document]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        case (fun(Target_N66735) -> (erlang:get({Target_N66735, '$class'})):contains(Target_N66735, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66794) -> (erlang:get({Target_N66794, '$class'})):putF(Target_N66794, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, "Constructor(document)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get({'BodyData':getInstance(), 'NAME'})),
        lists:foreach(fun(Index) ->
            ABodyNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            ABodyValueNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({ABodyNode, '$class'})):getChildNodes(ABodyNode)),
            erlang:put({This, body}, 'DomNodeHelper':getTextNodeValue(ABodyValueNode)),
            TitleNode = 'DomSearchHelper':getNode(erlang:get({'TitleData':getInstance(), 'NAME'}), (erlang:get({ABodyNode, '$class'})):getChildNodes(ABodyNode)),
            erlang:put({This, titleValidation}, 'TitleNotRequiredValidation':new(TitleNode)),
            case (Index > 1) of
                true ->
                case (fun(Target_N67260) -> (erlang:get({Target_N67260, '$class'})):contains(Target_N67260, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):putF(Target_N67319, "To Many Body Nodes", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N67493'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        case (fun(Target_N67504) -> (erlang:get({Target_N67504, '$class'})):contains(Target_N67504, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67563) -> (erlang:get({Target_N67563, '$class'})):putF(Target_N67563, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "Constructor(hashmap)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):getFormData(This, HashMap).


% throws Exception
getFormData(This, HashMap) ->
        erlang:put({This, body}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'BodyData':getInstance(), 'NAME'}))),
        erlang:put({This, titleValidation}, 'TitleNotRequiredValidation':new(HashMap)).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N67860', isValid}, true),
            case (fun(Target_N67922) -> (erlang:get({Target_N67922, '$class'})):contains(Target_N67922, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67981) -> (erlang:get({Target_N67981, '$class'})):putF(Target_N67981, "TitleBodyValidation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N68040) -> (erlang:get({Target_N68040, '$class'})):isValidNotRequired(Target_N68040, erlang:get({This, body}), erlang:get({'BodyData':getInstance(), 'MIN'}), erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))) end)('StringValidationUtil':getInstance())) of
                true ->
                erlang:put({local, ?MODULE, 'N67860', isValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N68167) -> (erlang:get({Target_N68167, '$class'})):booleanValue(Target_N68167) end)((fun(Target_N68174) -> (erlang:get({Target_N68174, '$class'})):isValid(Target_N68174) end)(erlang:get({This, titleValidation})))) of
                true ->
                erlang:put({local, ?MODULE, 'N67860', isValid}, false);
                false -> ok
            end,
            case (fun(Target_N68239) -> (erlang:get({Target_N68239, '$class'})):contains(Target_N68239, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68298) -> (erlang:get({Target_N68298, '$class'})):putF(Target_N68298, allbinary_java:string_concat(["TitleBodyValidation: ", erlang:get({local, ?MODULE, 'N67860', isValid})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N67860', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68390) -> (erlang:get({Target_N68390, '$class'})):contains(Target_N68390, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68449) -> (erlang:get({Target_N68449, '$class'})):put(Target_N68449, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N68818) -> (erlang:get({Target_N68818, '$class'})):contains(Target_N68818, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68877) -> (erlang:get({Target_N68877, '$class'})):put(Target_N68877, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        case (fun(Target_N69079) -> (erlang:get({Target_N69079, '$class'})):contains(Target_N69079, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69138) -> (erlang:get({Target_N69138, '$class'})):putF(Target_N69138, allbinary_java:string_concat(["Title Body: ", erlang:get({This, body})]), This, "toXmlNode(document)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'BodyData':getInstance(), 'NAME'}), erlang:get({This, body})),
        (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N69300) -> (erlang:get({Target_N69300, '$class'})):toXmlNode(Target_N69300, Document) end)(erlang:get({This, titleValidation}))),
        Node.

