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
% import java.util.HashMap
% import javax.mail.internet.MimeMessage
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbEmail').
-allbinary_package('org.allbinary.logic.communication.smtp').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements EmailInterface
-allbinary_implements(['EmailInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, email, undefined),
    ok.


new(Server, From, To, Subject, TextBody, HtmlAttachment, ContentBase) when (is_list(Server) orelse Server =:= undefined), (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Server, From, To, Subject, TextBody, HtmlAttachment, ContentBase),
    This.

'$init'(This, Server, From, To, Subject, TextBody, HtmlAttachment, ContentBase) when (is_list(Server) orelse Server =:= undefined), (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    init_fields(This),
        case (fun(Target_N65825) -> (erlang:get({Target_N65825, '$class'})):contains(Target_N65825, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            erlang:put({This, email}, 'Email':new(From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase, true));
            false ->
            erlang:put({This, email}, 'Email':new(From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase))
        end.

getMimeMessage(This) ->
        (fun(Target_N66235) -> (erlang:get({Target_N66235, '$class'})):getMimeMessage(Target_N66235) end)(erlang:get({This, email})).

getDebugInfo(This) ->
        (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):getDebugInfo(Target_N66288) end)(erlang:get({This, email})).

% throws Exception
log(This) ->
        (fun(Target_N66341) -> (erlang:get({Target_N66341, '$class'})):log(Target_N66341) end)(erlang:get({This, email})).

% throws Exception
toHashMap(This) ->
        (fun(Target_N66405) -> (erlang:get({Target_N66405, '$class'})):toHashMap(Target_N66405) end)(erlang:get({This, email})).

% throws Exception
toXmlNode(This, Document) ->
        (fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):toXmlNode(Target_N66469, Document) end)(erlang:get({This, email})).

getEmail(This) ->
        erlang:get({This, email}).

% throws Exception
toXmlDoc(This) ->
        (fun(Target_N66621) -> (erlang:get({Target_N66621, '$class'})):toXmlDoc(Target_N66621) end)(erlang:get({This, email})).

