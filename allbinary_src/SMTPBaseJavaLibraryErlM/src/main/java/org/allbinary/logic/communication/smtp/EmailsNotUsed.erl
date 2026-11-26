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
% package org.allbinary.logic.communication.smtp
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.BasicErrorNodeUtil
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EmailsNotUsed').
-allbinary_package('org.allbinary.logic.communication.smtp').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, emailInfoVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, emailInfoVector}, 'BasicArrayListD':new()).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            case (fun(Target_N66158) -> (erlang:get({Target_N66158, '$class'})):contains(Target_N66158, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66217) -> (erlang:get({Target_N66217, '$class'})):putF(Target_N66217, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "toXmlNode") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('EmailData', 'NAME'))),
            Size = (fun(Target_N66349) -> (erlang:get({Target_N66349, '$class'})):size(Target_N66349) end)(erlang:get({This, emailInfoVector})),
            lists:foreach(fun(Index) ->
                Email = (fun(Target_N66402) -> (erlang:get({Target_N66402, '$class'})):get(Target_N66402, Index) end)(erlang:get({This, emailInfoVector})),
                EmailNode = (erlang:get({Email, '$class'})):toXmlNode(Email, Document),
                case (EmailNode =/= undefined) of
                    true ->
                    (erlang:get({Node, '$class'})):appendChild(Node, EmailNode);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            case (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):contains(Target_N66638, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66697) -> (erlang:get({Target_N66697, '$class'})):putF(Target_N66697, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, "toXmlNode()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66776) -> (erlang:get({Target_N66776, '$class'})):contains(Target_N66776, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):put(Target_N66835, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlNode()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Error = "Error Processing Order.  Please contact us if error persists.<p/>",
            throw({'$return', 'BasicErrorNodeUtil':get(Document, Error)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

