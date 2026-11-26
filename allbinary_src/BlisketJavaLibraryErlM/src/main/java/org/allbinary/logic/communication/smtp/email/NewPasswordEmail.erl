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
% package org.allbinary.logic.communication.smtp.email
% import org.allbinary.business.user.UserInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.info.AdminEmailInfo
% import org.allbinary.logic.communication.smtp.info.BasicEmailInfo
% import org.allbinary.logic.communication.smtp.info.EmailInfo
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('NewPasswordEmail').
-allbinary_package('org.allbinary.logic.communication.smtp.email').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, userInterface, undefined),
    allbinary_java:init_field(This, newPassword, undefined),
    ok.


new(AbeClientInformation, UserInterface, NewPassword) when (is_list(NewPassword) orelse NewPassword =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, UserInterface, NewPassword),
    This.

'$init'(This, AbeClientInformation, UserInterface, NewPassword) when (is_list(NewPassword) orelse NewPassword =:= undefined) ->
    init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        erlang:put({This, userInterface}, UserInterface),
        erlang:put({This, newPassword}, NewPassword).

% throws Exception
process(This) ->
        (erlang:get({This, '$class'})):notifyStoreAdmin(This),
        (erlang:get({This, '$class'})):notifyUser(This).

% throws Exception
notifyStoreAdmin(This) ->
        try
            case (fun(Target_N66571) -> (erlang:get({Target_N66571, '$class'})):contains(Target_N66571, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66630) -> (erlang:get({Target_N66630, '$class'})):putF(Target_N66630, "notifyStoreAdmin", This, "notifyStoreAdmin") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            EmailSubject = allbinary_java:string_concat(["New Password For User: ", (fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):getUserName(Target_N66686) end)(erlang:get({This, userInterface}))]),
            EmailBody = allbinary_java:string_concat(["New Password: ", erlang:get({This, newPassword})]),
            BasicEmailInfo = 'AdminEmailInfo':new(EmailSubject, EmailBody),
            EmailInfo = 'EmailInfo':new(BasicEmailInfo),
            AdminUserEmailEventHandler = (fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):getInstance(Target_N66904, erlang:get({This, abeClientInformation}), erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'NEWPASSWORD'))) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
            (erlang:get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'NEWPASSWORD')), EmailInfo)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67044) -> (erlang:get({Target_N67044, '$class'})):contains(Target_N67044, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):put(Target_N67103, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "emailAdmin", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

% throws Exception
notifyUser(This) ->
        try
            case (fun(Target_N67232) -> (erlang:get({Target_N67232, '$class'})):contains(Target_N67232, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):putF(Target_N67291, "Email User", This, "notifyUser()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Subject = "New Password",
            Body = allbinary_java:string_concat(["New Password: ", erlang:get({This, newPassword})]),
            BasicEmailInfo = 'AdminEmailInfo':new(Subject, Body),
            EmailInfo = 'EmailInfo':new(BasicEmailInfo),
            UserEmailEventHandler = (fun(Target_N67541) -> (erlang:get({Target_N67541, '$class'})):getInstance(Target_N67541, erlang:get({This, abeClientInformation}), erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'NEWPASSWORD')), erlang:get({This, userInterface})) end)('UserEmailEventHandlerSingletons':getInstance()),
            (erlang:get({UserEmailEventHandler, '$class'})):receiveEmailInfo(UserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'NEWPASSWORD')), EmailInfo)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):contains(Target_N67684, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):put(Target_N67743, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "notifyUser", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

