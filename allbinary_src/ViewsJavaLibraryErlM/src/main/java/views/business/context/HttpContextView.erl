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
% package views.business.context
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.ContextTransformer
% import org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import views.HttpComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('HttpContextView').
-allbinary_package('views.business.context').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpComponentView']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66036) -> (erlang:get({Target_N66036, '$class'})):contains(Target_N66036, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66095) -> (erlang:get({Target_N66095, '$class'})):putF(Target_N66095, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setTransformDocumentInterface(This, 'TransformHttpRequestDocumentFactory':getInstance((erlang:get({This, '$class'})):getPageContext(This), (erlang:get({This, '$class'})):getWeblisketSession(This))).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):toXmlDoc(This),
            Success = 'XmlDocumentHelper':toString((erlang:get({This, '$class'})):getDoc(This)),
            Result = (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):translate(Target_N66371, Success) end)('ContextTransformer':new(erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):contains(Target_N66470, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):put(Target_N66529, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

