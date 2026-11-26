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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.info.AdminEmailInfo
% import org.allbinary.logic.communication.smtp.info.BasicEmailInfo
% import org.allbinary.logic.communication.smtp.info.EmailInfo
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory

-module('BasicTextEmailHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, hashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, pageContext}, PageContext),
        erlang:put({This, hashMap}, HashMap).

% throws Exception
send(This) ->
        AdminEmailSubject = (fun(Target_N66222) -> (erlang:get({Target_N66222, '$class'})):get(Target_N66222, "Subject") end)(erlang:get({This, hashMap})),
        AdminEmailTextBody = (fun(Target_N66287) -> (erlang:get({Target_N66287, '$class'})):get(Target_N66287, "Body") end)(erlang:get({This, hashMap})),
        AdminBasicEmailInfo = 'AdminEmailInfo':new(AdminEmailSubject, AdminEmailTextBody),
        AdminEmailInfo = 'EmailInfo':new(AdminBasicEmailInfo),
        AdminUserEmailEventHandler = (fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):getInstance(Target_N66469, erlang:get({This, abeClientInformation}), erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'INSTALLER'))) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
        (erlang:get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'INSTALLER')), AdminEmailInfo).

