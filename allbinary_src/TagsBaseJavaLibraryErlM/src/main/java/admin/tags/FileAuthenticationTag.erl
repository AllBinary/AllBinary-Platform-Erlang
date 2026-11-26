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
% package admin.tags
% import java.util.Calendar
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.JspTagException
% import javax.servlet.jsp.tagext.TagSupport
% import org.allbinary.business.init.InstallerInfo
% import org.allbinary.business.user.role.BasicUserRole
% import org.allbinary.business.user.role.BasicUserRoleFactory
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.http.request.session.BasicWeblisketSession
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.java.bool.BooleanUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.CustomTagSupport
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('FileAuthenticationTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTagSupport']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTagSupport', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, attemptsInteger, undefined),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, password, undefined),
    allbinary_java:init_field(This, newPassword, undefined),
    allbinary_java:init_field(This, authenticated, undefined),
    allbinary_java:init_field(This, sessionUserName, undefined),
    allbinary_java:init_field(This, role, undefined),
    allbinary_java:init_field(This, timeout, undefined),
    allbinary_java:init_field(This, roles, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CustomTagSupport':'$init'(This),
    init_fields(This),
        ok.

setCommand(This, Command) when (is_list(Command) orelse Command =:= undefined) ->
        erlang:put({This, command}, Command);
setCommand(This, Argument1) ->
    'CustomTagSupport':setCommand(This, Argument1).

setUserName(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        erlang:put({This, userName}, UserName);
setUserName(This, Argument1) ->
    'CustomTagSupport':setUserName(This, Argument1).

setPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, password}, Value);
setPassword(This, Argument1) ->
    'CustomTagSupport':setPassword(This, Argument1).

setNewPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, newPassword}, Value);
setNewPassword(This, Argument1) ->
    'CustomTagSupport':setNewPassword(This, Argument1).

setRoles(This, Values) ->
        erlang:put({This, roles}, Values).

makeSessionValid(This, StoredRole, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):setAuthenticated(Target_N67111) end)(erlang:get({This, weblisketSession})),
        (fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):setRole(Target_N67134, StoredRole) end)(erlang:get({This, weblisketSession})),
        (fun(Target_N67168) -> (erlang:get({Target_N67168, '$class'})):setUserName(Target_N67168, UserName) end)(erlang:get({This, weblisketSession})),
        (fun(Target_N67202) -> (erlang:get({Target_N67202, '$class'})):removeAttribute(Target_N67202, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))) end)(erlang:get({This, request})),
        (fun(Target_N67244) -> (erlang:get({Target_N67244, '$class'})):removeAttribute(Target_N67244, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEPASSWORD'))) end)(erlang:get({This, request}));
makeSessionValid(This, Argument1, Argument2) ->
    'CustomTagSupport':makeSessionValid(This, Argument1, Argument2).

getFormData(This) ->
        erlang:put({This, authenticated}, (fun(Target_N67363) -> (erlang:get({Target_N67363, '$class'})):getAuthentication(Target_N67363) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, sessionUserName}, (fun(Target_N67402) -> (erlang:get({Target_N67402, '$class'})):getUserName(Target_N67402) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, role}, (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):getRole(Target_N67441) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, attemptsInteger}, (fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):getAttempts(Target_N67480) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, timeout}, (fun(Target_N67519) -> (erlang:get({Target_N67519, '$class'})):getTimeout(Target_N67519) end)(erlang:get({This, weblisketSession}))).

nextAttempt(This) ->
        case ((erlang:get({This, attemptsInteger}) =/= undefined) andalso ((fun(Target_N67595) -> (erlang:get({Target_N67595, '$class'})):intValue(Target_N67595) end)(erlang:get({This, attemptsInteger})) > 0)) of
            true ->
            (fun(Target_N67680) -> (erlang:get({Target_N67680, '$class'})):setAttempts(Target_N67680, ((fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):intValue(Target_N67717) end)(erlang:get({This, attemptsInteger})) + 1)) end)(erlang:get({This, weblisketSession}));
            false ->
            (fun(Target_N67628) -> (erlang:get({Target_N67628, '$class'})):setAttempts(Target_N67628, 1) end)(erlang:get({This, weblisketSession}))
        end.

% throws LicensingException
changePassword(This) ->
        try
        try
            UserName = (fun(Target_N67793) -> (erlang:get({Target_N67793, '$class'})):getParameter(Target_N67793, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))) end)(erlang:get({This, request})),
            Password = (fun(Target_N67862) -> (erlang:get({Target_N67862, '$class'})):getParameter(Target_N67862, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEPASSWORD'))) end)(erlang:get({This, request})),
            NewPassword = (fun(Target_N67927) -> (erlang:get({Target_N67927, '$class'})):getParameter(Target_N67927, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLENEWPASSWORD'))) end)(erlang:get({This, request})),
            NewReenteredPassword = (fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):getParameter(Target_N67992, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD'))) end)(erlang:get({This, request})),
            case ((erlang:get({NewPassword, '$class'})):compareTo(NewPassword, NewReenteredPassword) =/= 0) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            InstallerInfo = 'InstallerInfo':new(),
            case (erlang:get({InstallerInfo, '$class'})):isValid(InstallerInfo, UserName, Password) of
                true ->
                (erlang:get({InstallerInfo, '$class'})):setPassword(InstallerInfo, NewPassword),
                (erlang:get({InstallerInfo, '$class'})):write(InstallerInfo),
                (fun(Target_N68241) -> (erlang:get({Target_N68241, '$class'})):setUserName(Target_N68241, UserName) end)(erlang:get({This, weblisketSession})),
                (fun(Target_N68275) -> (erlang:get({Target_N68275, '$class'})):setPassword(Target_N68275, NewPassword) end)(erlang:get({This, weblisketSession})),
                throw({'$return', true});
                false -> ok
            end,
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

invalidateSession(This) ->
        try
        try
            (fun(Target_N68577) -> (erlang:get({Target_N68577, '$class'})):clear(Target_N68577) end)(erlang:get({This, weblisketSession})),
            throw({'$return', (fun(Target_N68600) -> (erlang:get({Target_N68600, '$class'})):intValue(Target_N68600) end)(erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE')))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68655) -> (erlang:get({Target_N68655, '$class'})):contains(Target_N68655, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68714) -> (erlang:get({Target_N68714, '$class'})):put(Target_N68714, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "invalidateSession()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isSessionOld(This) ->
        try
        try
            case (erlang:get({This, role}) =/= undefined) of
                true ->
                TimeCreated = (fun(Target_N68994) -> (erlang:get({Target_N68994, '$class'})):getCreationTime(Target_N68994) end)(erlang:get({This, weblisketSession})),
                SessionTimout = (fun(Target_N69036) -> (erlang:get({Target_N69036, '$class'})):getSessionTimeout(Target_N69036) end)(erlang:get({This, role})),
                Calendar = 'JavaCalendar':getInstance(),
                TimeFirst = ((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar) - SessionTimout),
                case (TimeFirst > TimeCreated) of
                    true ->
                    case (fun(Target_N69194) -> (erlang:get({Target_N69194, '$class'})):contains(Target_N69194, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        StringBuffer = 'StringMaker':new(),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Session Is Old - Timeout: "),
                        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, SessionTimout),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Eval: "),
                        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeFirst),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " > "),
                        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeCreated),
                        (fun(Target_N69466) -> (erlang:get({Target_N69466, '$class'})):putF(Target_N69466, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "isSessionOld()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    throw({'$return', (erlang:get({true, '$class'})):booleanValue(true)});
                    false -> ok
                end;
                false ->
                case (fun(Target_N68880) -> (erlang:get({Target_N68880, '$class'})):contains(Target_N68880, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68939) -> (erlang:get({Target_N68939, '$class'})):putF(Target_N68939, "Role Is Not In Session", This, "isSessionOld()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            throw({'$return', (fun(Target_N69552) -> (erlang:get({Target_N69552, '$class'})):booleanValue(Target_N69552) end)((erlang:get({This, '$class'})):isRarelyUsedSession(This))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69587) -> (erlang:get({Target_N69587, '$class'})):contains(Target_N69587, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69646) -> (erlang:get({Target_N69646, '$class'})):put(Target_N69646, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "isSessionOld()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isRarelyUsedSession(This) ->
        case (erlang:get({This, role}) =/= undefined) of
            true ->
            TimeCreated = (fun(Target_N69917) -> (erlang:get({Target_N69917, '$class'})):getCreationTime(Target_N69917) end)(erlang:get({This, weblisketSession})),
            LastAccess = (fun(Target_N69959) -> (erlang:get({Target_N69959, '$class'})):getLastAccessedTime(Target_N69959) end)(erlang:get({This, weblisketSession})),
            TimePassed = (fun(Target_N70001) -> (erlang:get({Target_N70001, '$class'})):getSessionInactivityTimeout(Target_N70001) end)(erlang:get({This, role})),
            Calendar = 'JavaCalendar':getInstance(),
            TimeFirst = ((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar) - LastAccess),
            case (fun(Target_N70130) -> (erlang:get({Target_N70130, '$class'})):contains(Target_N70130, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Session Is Rarely Used - Timeout: "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, LastAccess),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Eval: "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeFirst),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " > "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TimePassed),
                (fun(Target_N70402) -> (erlang:get({Target_N70402, '$class'})):putF(Target_N70402, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "isRarelyUsedSession()") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            case (fun(Target_N69803) -> (erlang:get({Target_N69803, '$class'})):contains(Target_N69803, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69862) -> (erlang:get({Target_N69862, '$class'})):putF(Target_N69862, "Role Is Not In Session", This, "isRarelyUsedSession()") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        false.

% throws LicensingException
isRoleValid(This) ->
        try
        try
            (erlang:get({This, '$class'})):makeSessionValid(This, erlang:get({'BasicUserRoleFactory':getInstance(), 'INSTALLER'}), erlang:get({This, userName})),
            throw({'$return', (erlang:get({true, '$class'})):booleanValue(true)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70609) -> (erlang:get({Target_N70609, '$class'})):contains(Target_N70609, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70668) -> (erlang:get({Target_N70668, '$class'})):put(Target_N70668, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "isRoleValid()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
validRole(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Trying New login<p>"),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set valid role",
            case (fun(Target_N70939) -> (erlang:get({Target_N70939, '$class'})):contains(Target_N70939, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70998) -> (erlang:get({Target_N70998, '$class'})):put(Target_N70998, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "validRole()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
invalidRole(This) ->
        try
        try
            (fun(Target_N71144) -> (erlang:get({Target_N71144, '$class'})):setAuthenticated(Target_N71144, false) end)(erlang:get({This, weblisketSession})),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Sorry your username and password is invalid on this page."),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Trying New login<p>"),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set role invalid",
            case (fun(Target_N71330) -> (erlang:get({Target_N71330, '$class'})):contains(Target_N71330, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71389) -> (erlang:get({Target_N71389, '$class'})):put(Target_N71389, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "invalidRole()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isAuthenticationSessionValid(This) ->
        try
        try
            case (fun(Target_N71535) -> (erlang:get({Target_N71535, '$class'})):getFromString(Target_N71535, erlang:get({This, authenticated})) end)('BooleanUtil':getInstance()) of
                true ->
                Size = (fun(Target_N71596) -> (erlang:get({Target_N71596, '$class'})):size(Target_N71596) end)(erlang:get({This, roles})),
                lists:foreach(fun(Index) ->
                    MustBeOfRole = (fun(Target_N71653) -> (erlang:get({Target_N71653, '$class'})):get(Target_N71653, Index) end)(erlang:get({This, roles})),
                    case ((erlang:get({This, sessionUserName}) =/= undefined) andalso (fun(Target_N71734) -> (erlang:get({Target_N71734, '$class'})):equals(Target_N71734, MustBeOfRole) end)(erlang:get({This, role}))) of
                        true ->
                        throw({'$return', (erlang:get({true, '$class'})):booleanValue(true)});
                        false -> ok
                    end
                end, lists:seq(0, Size - 1)),
                throw({'$return', (erlang:get({false, '$class'})):booleanValue(false)});
                false -> ok
            end,
            throw({'$return', (erlang:get({false, '$class'})):booleanValue(false)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71941) -> (erlang:get({Target_N71941, '$class'})):contains(Target_N71941, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72000) -> (erlang:get({Target_N72000, '$class'})):put(Target_N72000, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "isAuthenticationSessionValid()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processIfNewLogin(This) ->
        try
        try
            case (fun(Target_N72142) -> (erlang:get({Target_N72142, '$class'})):contains(Target_N72142, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72201) -> (erlang:get({Target_N72201, '$class'})):putF(Target_N72201, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Starting for User: ", erlang:get({This, userName})]), " Attempt: "]), (fun(Target_N72254) -> (erlang:get({Target_N72254, '$class'})):getAttempts(Target_N72254) end)(erlang:get({This, weblisketSession}))]), This, "processIfNewLogin()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case ((((erlang:get({This, userName}) =/= undefined) andalso ((fun(Target_N72325) -> (erlang:get({Target_N72325, '$class'})):compareTo(Target_N72325, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({This, userName})) =/= 0)) andalso (erlang:get({This, password}) =/= undefined)) andalso ((fun(Target_N72401) -> (erlang:get({Target_N72401, '$class'})):compareTo(Target_N72401, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({This, password})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N72123', login}, undefined),
                InstallerInfo = 'InstallerInfo':new(),
                case (erlang:get({InstallerInfo, '$class'})):isValid(InstallerInfo, erlang:get({This, userName}), erlang:get({This, password})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72123', login}, erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS')));
                    false ->
                    erlang:put({local, ?MODULE, 'N72123', login}, erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINFAILED')))
                end,
                case ((fun(Target_N72660) -> (erlang:get({Target_N72660, '$class'})):compareTo(Target_N72660, erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS'))) end)(erlang:get({local, ?MODULE, 'N72123', login})) =:= 0) of
                    true ->
                    (fun(Target_N72708) -> (erlang:get({Target_N72708, '$class'})):setAttempts(Target_N72708, 0) end)(erlang:get({This, weblisketSession})),
                    throw({'$return', (erlang:get({true, '$class'})):booleanValue(true)});
                    false -> ok
                end,
                (erlang:get({This, '$class'})):nextAttempt(This),
                throw({'$return', (erlang:get({false, '$class'})):booleanValue(false)});
                false -> ok
            end,
            (erlang:get({This, '$class'})):nextAttempt(This),
            throw({'$return', (erlang:get({false, '$class'})):booleanValue(false)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72885) -> (erlang:get({Target_N72885, '$class'})):contains(Target_N72885, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72944) -> (erlang:get({Target_N72944, '$class'})):put(Target_N72944, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "processIfNewLogin()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processInvalidation(This) ->
        try
        try
            case (fun(Target_N73086) -> (erlang:get({Target_N73086, '$class'})):getFromString(Target_N73086, erlang:get({This, timeout})) end)('BooleanUtil':getInstance()) of
                true ->
                (erlang:get({This, '$class'})):invalidateSession(This),
                throw({'$return', (erlang:get({true, '$class'})):booleanValue(true)});
                false -> ok
            end,
            begin
                (fun(Target_N73183) -> (erlang:get({Target_N73183, '$class'})):setTimeout(Target_N73183, erlang:get({'BooleanFactory':getInstance(), 'TRUE_STRING'})) end)(erlang:get({This, weblisketSession})),
                throw({'$return', (erlang:get({false, '$class'})):booleanValue(false)})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73275) -> (erlang:get({Target_N73275, '$class'})):contains(Target_N73275, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73334) -> (erlang:get({Target_N73334, '$class'})):put(Target_N73334, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "isSetToInvalidate()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            StringUtil = 'StringUtil':getInstance(),
            erlang:put({This, request}, (fun(Target_N73544) -> (erlang:get({Target_N73544, '$class'})):getRequest(Target_N73544) end)(erlang:get({This, pageContext}))),
            erlang:put({This, weblisketSession}, 'BasicWeblisketSession':new(erlang:get({This, pageContext}))),
            (erlang:get({This, '$class'})):getFormData(This),
            case (fun(Target_N73632) -> (erlang:get({Target_N73632, '$class'})):contains(Target_N73632, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73691) -> (erlang:get({Target_N73691, '$class'})):putF(Target_N73691, "Started", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (erlang:get({This, command}) =/= undefined) of
                true ->
                case ((fun(Target_N73777) -> (erlang:get({Target_N73777, '$class'})):compareTo(Target_N73777, erlang:get(allbinary_java:static_key('GLOBALS2', 'CHANGEPASSWORD'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case (fun(Target_N76475) -> (erlang:get({Target_N76475, '$class'})):contains(Target_N76475, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N76534) -> (erlang:get({Target_N76534, '$class'})):putF(Target_N76534, "Change Password", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    case (not (erlang:get({This, '$class'})):changePassword(This)) of
                        true ->
                        (fun(Target_N76667) -> (erlang:get({Target_N76667, '$class'})):print(Target_N76667, "Password Change Attempt Failed.<p>") end)((fun(Target_N76674) -> (erlang:get({Target_N76674, '$class'})):getOut(Target_N76674) end)(erlang:get({This, pageContext}))),
                        throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                        false ->
                        (fun(Target_N76613) -> (erlang:get({Target_N76613, '$class'})):print(Target_N76613, "Password Changed Successfully.<p>") end)((fun(Target_N76620) -> (erlang:get({Target_N76620, '$class'})):getOut(Target_N76620) end)(erlang:get({This, pageContext}))),
                        throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false ->
                    case ((fun(Target_N73827) -> (erlang:get({Target_N73827, '$class'})):compareTo(Target_N73827, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'INVALIDATESESSION'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case (fun(Target_N76338) -> (erlang:get({Target_N76338, '$class'})):contains(Target_N76338, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N76397) -> (erlang:get({Target_N76397, '$class'})):putF(Target_N76397, "INVALIDATESESSION", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    throw({'$return', (erlang:get({This, '$class'})):invalidateSession(This)});
                    false ->
                    case (erlang:get({This, '$class'})):isSessionOld(This) of
                        true ->
                        case (erlang:get({This, '$class'})):processInvalidation(This) of
                            true ->
                            case (fun(Target_N74146) -> (erlang:get({Target_N74146, '$class'})):contains(Target_N74146, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N74205) -> (erlang:get({Target_N74205, '$class'})):putF(Target_N74205, "Processing Invalidation", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            (fun(Target_N74260) -> (erlang:get({Target_N74260, '$class'})):print(Target_N74260, "Please login again.<p>") end)((fun(Target_N74267) -> (erlang:get({Target_N74267, '$class'})):getOut(Target_N74267) end)(erlang:get({This, pageContext}))),
                            case ((fun(Target_N74303) -> (erlang:get({Target_N74303, '$class'})):compareTo(Target_N74303, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                            end;
                            false ->
                            case (fun(Target_N73916) -> (erlang:get({Target_N73916, '$class'})):contains(Target_N73916, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N73975) -> (erlang:get({Target_N73975, '$class'})):putF(Target_N73975, "Preparing session for invalidation", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            case ((fun(Target_N74034) -> (erlang:get({Target_N74034, '$class'})):compareTo(Target_N74034, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                            end
                        end;
                        false -> ok
                    end,
                    case ((((((erlang:get({This, userName}) =:= undefined) orelse ((fun(Target_N74460) -> (erlang:get({Target_N74460, '$class'})):compareTo(Target_N74460, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, userName})) =:= 0))) andalso (((erlang:get({This, password}) =:= undefined) orelse ((fun(Target_N74535) -> (erlang:get({Target_N74535, '$class'})):compareTo(Target_N74535, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, password})) =:= 0)))) andalso (erlang:get({This, roles}) =/= undefined)) andalso (erlang:get({This, '$class'})):isAuthenticationSessionValid(This)) of
                        true ->
                        case (fun(Target_N74621) -> (erlang:get({Target_N74621, '$class'})):contains(Target_N74621, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N74680) -> (erlang:get({Target_N74680, '$class'})):putF(Target_N74680, "Authenticated session is valid", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case ((fun(Target_N74739) -> (erlang:get({Target_N74739, '$class'})):compareTo(Target_N74739, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                            true ->
                            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))});
                            false ->
                            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))})
                        end;
                        false -> ok
                    end,
                    case (((erlang:get({This, userName}) =/= undefined) andalso (erlang:get({This, password}) =/= undefined)) andalso (erlang:get({This, '$class'})):processIfNewLogin(This)) of
                        true ->
                        case (fun(Target_N75244) -> (erlang:get({Target_N75244, '$class'})):contains(Target_N75244, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N75303) -> (erlang:get({Target_N75303, '$class'})):putF(Target_N75303, "Processing new login.", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case (erlang:get({This, '$class'})):isRoleValid(This) of
                            true ->
                            case (fun(Target_N75626) -> (erlang:get({Target_N75626, '$class'})):contains(Target_N75626, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N75685) -> (erlang:get({Target_N75685, '$class'})):putF(Target_N75685, "Role is valid - Processing new login", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            (fun(Target_N75740) -> (erlang:get({Target_N75740, '$class'})):print(Target_N75740, (erlang:get({This, '$class'})):validRole(This)) end)((fun(Target_N75747) -> (erlang:get({Target_N75747, '$class'})):getOut(Target_N75747) end)(erlang:get({This, pageContext}))),
                            case ((fun(Target_N75783) -> (erlang:get({Target_N75783, '$class'})):compareTo(Target_N75783, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                            end;
                            false ->
                            case (fun(Target_N75377) -> (erlang:get({Target_N75377, '$class'})):contains(Target_N75377, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N75436) -> (erlang:get({Target_N75436, '$class'})):putF(Target_N75436, "Role is not valid - Processing new login", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            (fun(Target_N75491) -> (erlang:get({Target_N75491, '$class'})):print(Target_N75491, (erlang:get({This, '$class'})):invalidRole(This)) end)((fun(Target_N75498) -> (erlang:get({Target_N75498, '$class'})):getOut(Target_N75498) end)(erlang:get({This, pageContext}))),
                            case ((fun(Target_N75534) -> (erlang:get({Target_N75534, '$class'})):compareTo(Target_N75534, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))})
                            end
                        end;
                        false ->
                        case (fun(Target_N74914) -> (erlang:get({Target_N74914, '$class'})):contains(Target_N74914, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N74973) -> (erlang:get({Target_N74973, '$class'})):putF(Target_N74973, "Invalid Login", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case ((((erlang:get({This, userName}) =/= undefined) andalso ((fun(Target_N75063) -> (erlang:get({Target_N75063, '$class'})):compareTo(Target_N75063, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({This, userName})) =/= 0)) andalso (erlang:get({This, password}) =/= undefined)) andalso ((fun(Target_N75139) -> (erlang:get({Target_N75139, '$class'})):compareTo(Target_N75139, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({This, password})) =/= 0)) of
                            true ->
                            (fun(Target_N75199) -> (erlang:get({Target_N75199, '$class'})):print(Target_N75199, "Sorry your username and/or password is invalid.<p>") end)((fun(Target_N75206) -> (erlang:get({Target_N75206, '$class'})):getOut(Target_N75206) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end
                    end,
                    case (fun(Target_N75874) -> (erlang:get({Target_N75874, '$class'})):contains(Target_N75874, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        StringBuffer = 'StringMaker':new(),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Major authentication error - userName: "),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, userName})),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Password: "),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, password})),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Command: "),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, command})),
                        (fun(Target_N76155) -> (erlang:get({Target_N76155, '$class'})):putF(Target_N76155, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    case ((fun(Target_N76226) -> (erlang:get({Target_N76226, '$class'})):compareTo(Target_N76226, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                        true ->
                        throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                        false ->
                        throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                    end
                end
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

