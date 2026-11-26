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
% package org.allbinary.logic.visual.transform.data
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformDocument').
-allbinary_package('org.allbinary.logic.visual.transform.data').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformDocumentInterface
-allbinary_implements(['TransformDocumentInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, baseNode, undefined),
    allbinary_java:init_field(This, document, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            erlang:put({This, document}, 'DomDocumentHelper':create()),
            AllbinaryNode = (fun(Target_N66137) -> (erlang:get({Target_N66137, '$class'})):createElement(Target_N66137, "allbinary") end)(erlang:get({This, document})),
            erlang:put({This, baseNode}, AllbinaryNode),
            (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):appendChild(Target_N66210, erlang:get({This, baseNode})) end)(erlang:get({This, document})),
            case (fun(Target_N66247) -> (erlang:get({Target_N66247, '$class'})):contains(Target_N66247, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66306) -> (erlang:get({Target_N66306, '$class'})):putF(Target_N66306, (erlang:get({This, '$class'})):log(This), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):contains(Target_N66380, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):put(Target_N66439, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

getBaseNode(This) ->
        erlang:get({This, baseNode}).

getDoc(This) ->
        erlang:get({This, document}).

% throws Exception
log(This) ->
        StringBuffer = 'StringMaker':new(),
        case (erlang:get({This, baseNode}) =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "BaseNode: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):getNodeName(Target_N66818) end)(erlang:get({This, baseNode})));
            false ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Log-Error: BaseNode is Null")
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nDocument: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'XmlDocumentHelper':toString(erlang:get({This, document}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

