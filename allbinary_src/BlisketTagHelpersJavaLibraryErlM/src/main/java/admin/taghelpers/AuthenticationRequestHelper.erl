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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.password.Password
% import org.allbinary.business.user.role.BasicUserRole
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.data.tables.user.UserEntityInterface
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionData
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.email.NewPasswordEmail
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AuthenticationRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, request, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(PageContext, 'HttpServletRequest')), '$ctor_N66657'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66499} -> apply(?MODULE, AllBinaryCtor_N66499, [This, HashMap, PageContext]);
        false ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66657'(This, HashMap, HttpServletRequest) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, HttpServletRequest)),
        erlang:put({This, request}, HttpServletRequest).


% throws Exception
generateNewPassword(This) ->
        try
        case ((erlang:get({This, weblisketSession}) =/= undefined) andalso ((fun(Target_N66833) -> (erlang:get({Target_N66833, '$class'})):getId(Target_N66833) end)(erlang:get({This, weblisketSession})) =/= undefined)) of
            true ->
            StartIndex = (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):length(Target_N66903) end)((fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):getId(Target_N66910) end)(erlang:get({This, weblisketSession}))),
            case (StartIndex >= 8) of
                true ->
                throw({'$return', (fun(Target_N67000) -> (erlang:get({Target_N67000, '$class'})):substring(Target_N67000, (StartIndex - 8)) end)((fun(Target_N67007) -> (erlang:get({Target_N67007, '$class'})):getId(Target_N67007) end)(erlang:get({This, weblisketSession})))});
                false ->
                erlang:error({'Exception', "Error Generating New Password"})
            end;
            false ->
            erlang:error({'Exception', "No Session Available For Generating New Password"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

newPassword(This) ->
        try
        try
            UserName = (fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):getParameter(Target_N67118, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))) end)(erlang:get({This, request})),
            Email = (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):getParameter(Target_N67183, erlang:get(allbinary_java:static_key('UserData', 'MAINEMAIL'))) end)(erlang:get({This, request})),
            case (fun(Target_N67240) -> (erlang:get({Target_N67240, '$class'})):contains(Target_N67240, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):putF(Target_N67299, allbinary_java:string_concat(["Generating New Password For: ", UserName]), This, "newPassword()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            UserEntityInterface = 'UserEntityFactory':getInstance(),
            UserInterface = (erlang:get({UserEntityInterface, '$class'})):getUser(UserEntityInterface, UserName),
            case ((fun(Target_N67457) -> (erlang:get({Target_N67457, '$class'})):compareTo(Target_N67457, Email) end)((erlang:get({UserInterface, '$class'})):getMainEmail(UserInterface)) =/= 0) of
                true ->
                case (((erlang:get({UserInterface, '$class'})):getSecondaryEmail(UserInterface) =/= undefined) andalso ((fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):compareTo(Target_N67537, Email) end)((erlang:get({UserInterface, '$class'})):getSecondaryEmail(UserInterface)) =/= 0)) of
                    true ->
                    case (fun(Target_N67586) -> (erlang:get({Target_N67586, '$class'})):contains(Target_N67586, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):putF(Target_N67645, "Requested Email Is Not In User Profile", This, "newPassword()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    throw({'$return', false});
                    false -> ok
                end;
                false -> ok
            end,
            NewPassword = (erlang:get({This, '$class'})):generateNewPassword(This),
            (erlang:get({UserInterface, '$class'})):setPassword(UserInterface, NewPassword),
            NewPasswordHashMap = (erlang:get({UserInterface, '$class'})):toPasswordHashMap(UserInterface),
            (fun(Target_N67827) -> (erlang:get({Target_N67827, '$class'})):update(Target_N67827, UserName, NewPasswordHashMap) end)('UserEntityFactory':getInstance()),
            (fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):process(Target_N67874) end)('NewPasswordEmail':new(erlang:get({This, abeClientInformation}), UserInterface, NewPassword)),
            case (fun(Target_N67932) -> (erlang:get({Target_N67932, '$class'})):contains(Target_N67932, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67991) -> (erlang:get({Target_N67991, '$class'})):putF(Target_N67991, allbinary_java:string_concat(["Generated New Password For: ", UserName]), This, "newPassword()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68076) -> (erlang:get({Target_N68076, '$class'})):contains(Target_N68076, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):put(Target_N68135, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "newPassword()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

changePassword(This) ->
        try
        try
            UserName = (fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):getParameter(Target_N68286, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))) end)(erlang:get({This, request})),
            PasswordString = (fun(Target_N68351) -> (erlang:get({Target_N68351, '$class'})):getParameter(Target_N68351, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEPASSWORD'))) end)(erlang:get({This, request})),
            NewPassword = (fun(Target_N68416) -> (erlang:get({Target_N68416, '$class'})):getParameter(Target_N68416, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLENEWPASSWORD'))) end)(erlang:get({This, request})),
            NewReenteredPassword = (fun(Target_N68481) -> (erlang:get({Target_N68481, '$class'})):getParameter(Target_N68481, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD'))) end)(erlang:get({This, request})),
            case (fun(Target_N68538) -> (erlang:get({Target_N68538, '$class'})):contains(Target_N68538, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68597) -> (erlang:get({Target_N68597, '$class'})):putF(Target_N68597, allbinary_java:string_concat(["Changing Password For User: ", UserName]), This, "changePassword()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Password = 'Password':new(NewPassword),
            case (not (fun(Target_N68708) -> (erlang:get({Target_N68708, '$class'})):booleanValue(Target_N68708) end)((erlang:get({Password, '$class'})):isValid(Password))) of
                true ->
                case (fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):contains(Target_N68741, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68800) -> (erlang:get({Target_N68800, '$class'})):putF(Target_N68800, "New Password Is Not Valid", This, "changePassword()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((erlang:get({NewPassword, '$class'})):compareTo(NewPassword, NewReenteredPassword) =/= 0) of
                true ->
                case (fun(Target_N68907) -> (erlang:get({Target_N68907, '$class'})):contains(Target_N68907, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68966) -> (erlang:get({Target_N68966, '$class'})):putF(Target_N68966, "New Password Fields Do Not Match", This, "changePassword()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            SessionPassword = (fun(Target_N69037) -> (erlang:get({Target_N69037, '$class'})):getPassword(Target_N69037) end)(erlang:get({This, weblisketSession})),
            UserEntityInterface = 'UserEntityFactory':getInstance(),
            UserInterface = (erlang:get({UserEntityInterface, '$class'})):getUser(UserEntityInterface, UserName),
            Login = (erlang:get({UserEntityInterface, '$class'})):login(UserEntityInterface, UserName, PasswordString),
            case ((erlang:get({Login, '$class'})):compareTo(Login, erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS'))) =:= 0) of
                true ->
                case (fun(Target_N69286) -> (erlang:get({Target_N69286, '$class'})):contains(Target_N69286, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69345) -> (erlang:get({Target_N69345, '$class'})):putF(Target_N69345, "Authentication Successful", This, "changePassword()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                NewPasswordHashMap = (erlang:get({Password, '$class'})):toHashMap(Password, undefined),
                (fun(Target_N69434) -> (erlang:get({Target_N69434, '$class'})):update(Target_N69434, UserName, NewPasswordHashMap) end)('UserEntityFactory':getInstance()),
                (fun(Target_N69481) -> (erlang:get({Target_N69481, '$class'})):process(Target_N69481) end)('NewPasswordEmail':new(erlang:get({This, abeClientInformation}), UserInterface, NewPassword)),
                throw({'$return', true});
                false -> ok
            end,
            case (fun(Target_N69562) -> (erlang:get({Target_N69562, '$class'})):contains(Target_N69562, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69621) -> (erlang:get({Target_N69621, '$class'})):putF(Target_N69621, "Authentication Failed", This, "changePassword()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69693) -> (erlang:get({Target_N69693, '$class'})):contains(Target_N69693, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69752) -> (erlang:get({Target_N69752, '$class'})):put(Target_N69752, "Authentication Failed", This, "changePassword()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isRoleValid(This, UserName, Password, Roles) when (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        try
        try
            UserEntityInterface = 'UserEntityFactory':getInstance(),
            UserInterface = (erlang:get({UserEntityInterface, '$class'})):getUser(UserEntityInterface, UserName),
            case ((erlang:get({UserInterface, '$class'})):getRole(UserInterface) =:= undefined) of
                true ->
                case (fun(Target_N70009) -> (erlang:get({Target_N70009, '$class'})):contains(Target_N70009, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70068) -> (erlang:get({Target_N70068, '$class'})):putF(Target_N70068, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Role is null: ", (erlang:get({UserInterface, '$class'})):getRole(UserInterface)]), " Valid Roles: "]), (erlang:get({Roles, '$class'})):toString(Roles)]), This, "isRoleValid()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            BasicUserRoleArray = (erlang:get({Roles, '$class'})):toArray(Roles),
            Size = array:size(BasicUserRoleArray),
            lists:foreach(fun(Index) ->
                NextRole = array:get(Index, BasicUserRoleArray),
                case (fun(Target_N70350) -> (erlang:get({Target_N70350, '$class'})):equals(Target_N70350, NextRole) end)((fun(Target_N70357) -> (erlang:get({Target_N70357, '$class'})):getBasicUserRole(Target_N70357) end)((erlang:get({UserInterface, '$class'})):getRole(UserInterface))) of
                    true ->
                    (erlang:get({UserInterface, '$class'})):validateSession(UserInterface, erlang:get({This, weblisketSession})),
                    (fun(Target_N70451) -> (erlang:get({Target_N70451, '$class'})):removeAttribute(Target_N70451, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))) end)(erlang:get({This, request})),
                    (fun(Target_N70493) -> (erlang:get({Target_N70493, '$class'})):removeAttribute(Target_N70493, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEPASSWORD'))) end)(erlang:get({This, request})),
                    throw({'$return', true});
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            case (fun(Target_N70624) -> (erlang:get({Target_N70624, '$class'})):contains(Target_N70624, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Role is not valid: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70766) -> (erlang:get({Target_N70766, '$class'})):toString(Target_N70766) end)((erlang:get({UserInterface, '$class'})):getRole(UserInterface))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Valid Roles: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Roles, '$class'})):toString(Roles)),
                (fun(Target_N70862) -> (erlang:get({Target_N70862, '$class'})):putF(Target_N70862, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "isRoleValid()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70950) -> (erlang:get({Target_N70950, '$class'})):contains(Target_N70950, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71009) -> (erlang:get({Target_N71009, '$class'})):put(Target_N71009, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "isRoleValid()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isRoleValid(This, Argument1, Argument2, Argument3) ->
    'TagHelper':isRoleValid(This, Argument1, Argument2, Argument3).

