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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, title, undefined),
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
        erlang:put({This, title}, 'TitleValidation':new()).

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Document, 'HashMap')), '$ctor_N66438'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66229} -> apply(?MODULE, AllBinaryCtor_N66229, [This, Document]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        Node = 'DomSearchHelper':getNode(erlang:get({'TitleData':getInstance(), 'NAME'}), (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get({'PageData':getInstance(), 'NAME'}))),
        erlang:put({This, title}, 'TitleValidation':new(Node))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66438'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, HashMap).


getFormData(This, HashMap) ->
        erlang:put({This, title}, 'TitleValidation':new(HashMap)).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66594', valid}, true),
            case (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):contains(Target_N66656, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66715) -> (erlang:get({Target_N66715, '$class'})):putF(Target_N66715, "PageValidation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N66774) -> (erlang:get({Target_N66774, '$class'})):booleanValue(Target_N66774) end)((fun(Target_N66781) -> (erlang:get({Target_N66781, '$class'})):isValid(Target_N66781) end)(erlang:get({This, title})))) of
                true ->
                erlang:put({local, ?MODULE, 'N66594', valid}, false);
                false -> ok
            end,
            case (fun(Target_N66846) -> (erlang:get({Target_N66846, '$class'})):contains(Target_N66846, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):putF(Target_N66905, allbinary_java:string_concat(["PageValidation: ", erlang:get({local, ?MODULE, 'N66594', valid})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66594', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):contains(Target_N66997, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67056) -> (erlang:get({Target_N67056, '$class'})):put(Target_N67056, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (not (fun(Target_N67242) -> (erlang:get({Target_N67242, '$class'})):booleanValue(Target_N67242) end)((fun(Target_N67249) -> (erlang:get({Target_N67249, '$class'})):isValid(Target_N67249) end)(erlang:get({This, title})))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67295) -> (erlang:get({Target_N67295, '$class'})):validationInfo(Target_N67295) end)(erlang:get({This, title})));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67355) -> (erlang:get({Target_N67355, '$class'})):contains(Target_N67355, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):put(Target_N67414, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'PageData':getInstance(), 'NAME'})),
        (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N67703) -> (erlang:get({Target_N67703, '$class'})):toXmlNode(Target_N67703, Document) end)(erlang:get({This, title}))),
        Node.

