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
% package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData
% import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('HeadingValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.hedges.heading').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, logo, undefined),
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
        erlang:put({This, title}, 'TitleValidation':new()),
        erlang:put({This, logo}, 'LogoValidation':new()).

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Document, 'HashMap')), '$ctor_N66804'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66401} -> apply(?MODULE, AllBinaryCtor_N66401, [This, Document]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        HeadingNodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key('HeadingData', 'NAME'))),
        TitleNode = 'DomSearchHelper':getNode(erlang:get({'TitleData':getInstance(), 'NAME'}), (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):getChildNodes(Target_N66523) end)((erlang:get({HeadingNodeList, '$class'})):item(HeadingNodeList, 0))),
        LogoNode = 'DomSearchHelper':getNode(erlang:get({'LogoData':getInstance(), 'NAME'}), (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):getChildNodes(Target_N66624) end)((erlang:get({HeadingNodeList, '$class'})):item(HeadingNodeList, 0))),
        erlang:put({This, title}, 'TitleValidation':new(TitleNode)),
        erlang:put({This, logo}, 'LogoValidation':new(LogoNode))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66804'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, HashMap).


% throws Exception
getFormData(This, HashMap) ->
        erlang:put({This, title}, 'TitleValidation':new(HashMap)),
        erlang:put({This, logo}, 'LogoValidation':new(HashMap)).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N67025', valid}, true),
            erlang:put({local, ?MODULE, 'N67025', titleValid}, true),
            erlang:put({local, ?MODULE, 'N67025', logoValid}, true),
            case (fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):contains(Target_N67173, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67232) -> (erlang:get({Target_N67232, '$class'})):putF(Target_N67232, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N67306) -> (erlang:get({Target_N67306, '$class'})):booleanValue(Target_N67306) end)((fun(Target_N67313) -> (erlang:get({Target_N67313, '$class'})):isValid(Target_N67313) end)(erlang:get({This, title})))) of
                true ->
                erlang:put({local, ?MODULE, 'N67025', titleValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):booleanValue(Target_N67382) end)((fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):isValid(Target_N67389) end)(erlang:get({This, logo})))) of
                true ->
                erlang:put({local, ?MODULE, 'N67025', logoValid}, false);
                false ->
                (fun(Target_N67418) -> (erlang:get({Target_N67418, '$class'})):processLogoFile(Target_N67418) end)(erlang:get({This, logo}))
            end,
            case ((not (fun(Target_N67492) -> (erlang:get({Target_N67492, '$class'})):booleanValue(Target_N67492) end)(erlang:get({local, ?MODULE, 'N67025', titleValid}))) andalso (not (fun(Target_N67513) -> (erlang:get({Target_N67513, '$class'})):booleanValue(Target_N67513) end)(erlang:get({local, ?MODULE, 'N67025', logoValid})))) of
                true ->
                erlang:put({local, ?MODULE, 'N67025', valid}, false);
                false -> ok
            end,
            case (fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):contains(Target_N67575, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):putF(Target_N67634, allbinary_java:string_concat(["HeadingValidation: ", erlang:get({local, ?MODULE, 'N67025', valid})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N67025', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67726) -> (erlang:get({Target_N67726, '$class'})):contains(Target_N67726, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67785) -> (erlang:get({Target_N67785, '$class'})):put(Target_N67785, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N67909', valid}, true),
            erlang:put({local, ?MODULE, 'N67909', titleValid}, true),
            erlang:put({local, ?MODULE, 'N67909', logoValid}, true),
            StringBuffer = 'StringMaker':new(),
            case (not (fun(Target_N68100) -> (erlang:get({Target_N68100, '$class'})):booleanValue(Target_N68100) end)((fun(Target_N68107) -> (erlang:get({Target_N68107, '$class'})):isValid(Target_N68107) end)(erlang:get({This, title})))) of
                true ->
                erlang:put({local, ?MODULE, 'N67909', titleValid}, false);
                false -> ok
            end,
            case (not (fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):booleanValue(Target_N68176) end)((fun(Target_N68183) -> (erlang:get({Target_N68183, '$class'})):isValid(Target_N68183) end)(erlang:get({This, logo})))) of
                true ->
                erlang:put({local, ?MODULE, 'N67909', logoValid}, false);
                false -> ok
            end,
            case ((not (fun(Target_N68256) -> (erlang:get({Target_N68256, '$class'})):booleanValue(Target_N68256) end)(erlang:get({local, ?MODULE, 'N67909', titleValid}))) andalso (not (fun(Target_N68277) -> (erlang:get({Target_N68277, '$class'})):booleanValue(Target_N68277) end)(erlang:get({local, ?MODULE, 'N67909', logoValid})))) of
                true ->
                erlang:put({local, ?MODULE, 'N67909', valid}, false);
                false -> ok
            end,
            case (not (fun(Target_N68343) -> (erlang:get({Target_N68343, '$class'})):booleanValue(Target_N68343) end)(erlang:get({local, ?MODULE, 'N67909', valid}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Include a title and/or logo for the header.");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68430) -> (erlang:get({Target_N68430, '$class'})):contains(Target_N68430, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68489) -> (erlang:get({Target_N68489, '$class'})):put(Target_N68489, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('HeadingData', 'NAME'))),
        (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N68770) -> (erlang:get({Target_N68770, '$class'})):toXmlNode(Target_N68770, Document) end)(erlang:get({This, logo}))),
        (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N68823) -> (erlang:get({Target_N68823, '$class'})):toXmlNode(Target_N68823, Document) end)(erlang:get({This, title}))),
        Node.

