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
% import org.allbinary.logic.communication.smtp.info.BasicEmailInfo
% import org.allbinary.logic.communication.smtp.info.EmailInfo
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('BasicEmail').
-allbinary_package('org.allbinary.logic.communication.smtp').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements EmailInterface
-allbinary_implements(['EmailInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, email, undefined),
    ok.


new(EmailInfo, To) when (is_list(To) orelse To =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, EmailInfo, To),
    This.

'$init'(This, EmailInfo, To) when (is_list(To) orelse To =:= undefined) ->
    init_fields(This),
        BasicEmailInfo = (erlang:get({EmailInfo, '$class'})):getBasicEmailInfo(EmailInfo),
        erlang:put({This, email}, 'AbEmail':new((fun(Target_N65886) -> (erlang:get({Target_N65886, '$class'})):getSmtpServer(Target_N65886) end)((erlang:get({BasicEmailInfo, '$class'})):getEmailServerConfigurationInterface(BasicEmailInfo)), (fun(Target_N65910) -> (erlang:get({Target_N65910, '$class'})):getAccountName(Target_N65910) end)((erlang:get({BasicEmailInfo, '$class'})):getEmailServerConfigurationInterface(BasicEmailInfo)), To, (erlang:get({BasicEmailInfo, '$class'})):getSubject(BasicEmailInfo), (erlang:get({BasicEmailInfo, '$class'})):getTextBody(BasicEmailInfo), (erlang:get({EmailInfo, '$class'})):getHtmlAttachment(EmailInfo), (erlang:get({EmailInfo, '$class'})):getContentBase(EmailInfo))).

getEmail(This) ->
        (fun(Target_N66086) -> (erlang:get({Target_N66086, '$class'})):getEmail(Target_N66086) end)(erlang:get({This, email})).

getMimeMessage(This) ->
        (fun(Target_N66148) -> (erlang:get({Target_N66148, '$class'})):getMimeMessage(Target_N66148) end)(erlang:get({This, email})).

getDebugInfo(This) ->
        (fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):getDebugInfo(Target_N66201) end)(erlang:get({This, email})).

% throws Exception
log(This) ->
        (fun(Target_N66254) -> (erlang:get({Target_N66254, '$class'})):log(Target_N66254) end)(erlang:get({This, email})).

% throws Exception
toHashMap(This) ->
        (fun(Target_N66318) -> (erlang:get({Target_N66318, '$class'})):toHashMap(Target_N66318) end)(erlang:get({This, email})).

% throws Exception
toXmlNode(This, Document) ->
        (fun(Target_N66382) -> (erlang:get({Target_N66382, '$class'})):toXmlNode(Target_N66382, Document) end)(erlang:get({This, email})).

% throws Exception
toXmlDoc(This) ->
        (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):toXmlDoc(Target_N66477) end)(erlang:get({This, email})).

