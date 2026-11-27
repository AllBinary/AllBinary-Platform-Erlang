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
% package org.allbinary.logic.visual.transform.template.customizer.widgets.title
% import java.util.HashMap
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TitleValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.widgets.title').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationInterface
-allbinary_super(['TitleView']).
-allbinary_implements(['ValidationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TitleView', Function, Arguments).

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
        'TitleView':'$init'(This),
        init_fields(This).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'HashMap')), '$ctor_N66065'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65996} -> apply(?MODULE, AllBinaryCtor_N65996, [This, Node]);
        false ->
        'TitleView':'$init'(This, Node),
        init_fields(This)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66065'(This, HashMap) ->
        'TitleView':'$init'(This, HashMap),
        init_fields(This).


isValid(This) ->
        try
        try
            case (fun(Target_N66142) -> (erlang:get({Target_N66142, '$class'})):contains(Target_N66142, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):putF(Target_N66201, "TitleValidation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66123', valid}, true),
            case (not (fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):isValidRequired(Target_N66303, (erlang:get({This, '$class'})):getTitle(This), 1, erlang:get({'TitleData':getInstance(), 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                true ->
                erlang:put({local, ?MODULE, 'N66123', valid}, false);
                false -> ok
            end,
            case (fun(Target_N66414) -> (erlang:get({Target_N66414, '$class'})):contains(Target_N66414, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66473) -> (erlang:get({Target_N66473, '$class'})):putF(Target_N66473, allbinary_java:string_concat(["TitleValidation: ", erlang:get({local, ?MODULE, 'N66123', valid})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66123', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66565) -> (erlang:get({Target_N66565, '$class'})):contains(Target_N66565, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):put(Target_N66624, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Title is not valid."),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66865) -> (erlang:get({Target_N66865, '$class'})):contains(Target_N66865, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):put(Target_N66924, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

