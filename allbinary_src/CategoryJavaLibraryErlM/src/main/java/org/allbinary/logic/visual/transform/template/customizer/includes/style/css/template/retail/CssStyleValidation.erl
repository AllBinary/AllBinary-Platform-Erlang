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
% package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.control.validate.ValidationInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.dhtml.style.StyleData
% import org.allbinary.logic.visual.dhtml.style.StylesData
% import org.allbinary.logic.visual.dhtml.style.StylesValidationFactory
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CssStyleValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, cssStyleElementVector, undefined),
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
        erlang:put({This, cssStyleElementVector}, 'BasicArrayListD':new()).

new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Document, 'HashMap')), '$ctor_N66412'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66304} -> apply(?MODULE, AllBinaryCtor_N66304, [This, Document]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, cssStyleElementVector}, (fun(Target_N66330) -> (erlang:get({Target_N66330, '$class'})):getInstance(Target_N66330, Document) end)('StylesValidationFactory':getInstance()))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66412'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, cssStyleElementVector}, 'StylesValidationFactory':getInstance(HashMap)).


isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66512', isValid}, true),
            case (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):contains(Target_N66574, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66633) -> (erlang:get({Target_N66633, '$class'})):putF(Target_N66633, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Size = (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):size(Target_N66711) end)(erlang:get({This, cssStyleElementVector})),
            lists:foreach(fun(I) ->
                StyleValidationInterface = (fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):get(Target_N66764, I) end)(erlang:get({This, cssStyleElementVector})),
                case (not (fun(Target_N66826) -> (erlang:get({Target_N66826, '$class'})):booleanValue(Target_N66826) end)((erlang:get({StyleValidationInterface, '$class'})):isValid(StyleValidationInterface))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66512', isValid}, false);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            case (fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):contains(Target_N66961, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):putF(Target_N67020, allbinary_java:string_concat(["End: ", erlang:get({local, ?MODULE, 'N66512', isValid})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66512', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):contains(Target_N67112, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):put(Target_N67171, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):contains(Target_N67385, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67444) -> (erlang:get({Target_N67444, '$class'})):put(Target_N67444, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'StylesData':getInstance(), 'NAME'})),
        StyleNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'StyleData':getInstance(), 'NAME'})),
        (erlang:get({Node, '$class'})):appendChild(Node, StyleNode),
        Size = (fun(Target_N67825) -> (erlang:get({Target_N67825, '$class'})):size(Target_N67825) end)(erlang:get({This, cssStyleElementVector})),
        lists:foreach(fun(I) ->
            StyleDomNodeInterface = (fun(Target_N67878) -> (erlang:get({Target_N67878, '$class'})):get(Target_N67878, I) end)(erlang:get({This, cssStyleElementVector})),
            (erlang:get({StyleNode, '$class'})):appendChild(StyleNode, (erlang:get({StyleDomNodeInterface, '$class'})):toXmlNode(StyleDomNodeInterface, Document))
        end, lists:seq(0, Size - 1)),
        Node.

