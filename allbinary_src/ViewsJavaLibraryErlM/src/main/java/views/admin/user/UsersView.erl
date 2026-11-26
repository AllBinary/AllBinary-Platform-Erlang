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
% package views.admin.user
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.UserDomNode
% import org.allbinary.business.user.UsersData
% import org.allbinary.business.user.modules.User
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.HttpContextView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UsersView').
-allbinary_package('views.admin.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpContextView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpContextView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userVector, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpContextView':'$init'(This, TransformInfoInterface),
        init_fields(This).

toXmlNode(This, Document) ->
        try
        try
            UsersNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('UsersData', 'NAME'))),
            Size = (fun(Target_N66258) -> (erlang:get({Target_N66258, '$class'})):size(Target_N66258) end)(erlang:get({This, userVector})),
            lists:foreach(fun(Index) ->
                UserInterface = (fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):get(Target_N66311, Index) end)(erlang:get({This, userVector})),
                case (UserInterface =/= undefined) of
                    true ->
                    Node = (fun(Target_N66445) -> (erlang:get({Target_N66445, '$class'})):toXmlNode(Target_N66445, Document) end)('UserDomNode':new(UserInterface)),
                    (erlang:get({UsersNode, '$class'})):appendChild(UsersNode, Node);
                    false ->
                    (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):putF(Target_N66393, "UserHelper", This, "toXmlNode") end)(erlang:get({This, logUtil}))
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', UsersNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66630) -> (erlang:get({Target_N66630, '$class'})):contains(Target_N66630, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66689) -> (erlang:get({Target_N66689, '$class'})):put(Target_N66689, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpContextView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66939) -> (erlang:get({Target_N66939, '$class'})):contains(Target_N66939, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66998) -> (erlang:get({Target_N66998, '$class'})):put(Target_N66998, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

