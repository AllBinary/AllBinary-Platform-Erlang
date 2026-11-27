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
% package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.style.StylesData
% import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('GenericCssStyleValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.includes.style.css').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
        ok.

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Document, 'HashMap')), '$ctor_N66305'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66182} -> apply(?MODULE, AllBinaryCtor_N66182, [This, Document]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        NodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get({'StylesData':getInstance(), 'NAME'}))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66305'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, HashMap).


% throws Exception
getFormData(This, HashMap) ->
        ok.

isValid(This) ->
        try
        try
            IsValid = true,
            case (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):contains(Target_N66498, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66557) -> (erlang:get({Target_N66557, '$class'})):putF(Target_N66557, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (fun(Target_N66627) -> (erlang:get({Target_N66627, '$class'})):contains(Target_N66627, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):putF(Target_N66686, allbinary_java:string_concat(["End: ", IsValid]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', IsValid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):contains(Target_N66782, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):put(Target_N66841, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N67059) -> (erlang:get({Target_N67059, '$class'})):contains(Target_N67059, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):put(Target_N67118, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'BodyData':getInstance(), 'NAME'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        Node.

