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
    put({This, logUtil}, 'LogUtil':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CustomTagSupport':'$init'(This),
    init_fields(This),
        ok.

setCommand(This, Command) when (is_list(Command) orelse Command =:= undefined) ->
        put({This, command}, Command);
setCommand(This, Argument1) ->
    'CustomTagSupport':setCommand(This, Argument1).

setUserName(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        put({This, userName}, UserName);
setUserName(This, Argument1) ->
    'CustomTagSupport':setUserName(This, Argument1).

setPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, password}, Value);
setPassword(This, Argument1) ->
    'CustomTagSupport':setPassword(This, Argument1).

setNewPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, newPassword}, Value);
setNewPassword(This, Argument1) ->
    'CustomTagSupport':setNewPassword(This, Argument1).

setRoles(This, Values) ->
        put({This, roles}, Values).

makeSessionValid(This, StoredRole, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        (get({get({This, weblisketSession}), '$class'})):setAuthenticated(get({This, weblisketSession})),
        (get({get({This, weblisketSession}), '$class'})):setRole(get({This, weblisketSession}), StoredRole),
        (get({get({This, weblisketSession}), '$class'})):setUserName(get({This, weblisketSession}), UserName),
        (get({get({This, request}), '$class'})):removeAttribute(get({This, request}), get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))),
        (get({get({This, request}), '$class'})):removeAttribute(get({This, request}), get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEPASSWORD')));
makeSessionValid(This, Argument1, Argument2) ->
    'CustomTagSupport':makeSessionValid(This, Argument1, Argument2).

getFormData(This) ->
        put({This, authenticated}, (get({get({This, weblisketSession}), '$class'})):getAuthentication(get({This, weblisketSession}))),
        put({This, sessionUserName}, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))),
        put({This, role}, (get({get({This, weblisketSession}), '$class'})):getRole(get({This, weblisketSession}))),
        put({This, attemptsInteger}, (get({get({This, weblisketSession}), '$class'})):getAttempts(get({This, weblisketSession}))),
        put({This, timeout}, (get({get({This, weblisketSession}), '$class'})):getTimeout(get({This, weblisketSession}))).

nextAttempt(This) ->
        case ((get({This, attemptsInteger}) =/= undefined) andalso ((get({get({This, attemptsInteger}), '$class'})):intValue(get({This, attemptsInteger})) > 0)) of
            true ->
            (get({get({This, weblisketSession}), '$class'})):setAttempts(get({This, weblisketSession}), ((get({get({This, attemptsInteger}), '$class'})):intValue(get({This, attemptsInteger})) + 1));
            false ->
            (get({get({This, weblisketSession}), '$class'})):setAttempts(get({This, weblisketSession}), 1)
        end.

% throws LicensingException
changePassword(This) ->
        try
        try
            UserName = (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))),
            Password = (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEPASSWORD'))),
            NewPassword = (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLENEWPASSWORD'))),
            NewReenteredPassword = (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD'))),
            case ((get({NewPassword, '$class'})):compareTo(NewPassword, NewReenteredPassword) =/= 0) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            InstallerInfo = 'InstallerInfo':new(),
            case (get({InstallerInfo, '$class'})):isValid(InstallerInfo, UserName, Password) of
                true ->
                (get({InstallerInfo, '$class'})):setPassword(InstallerInfo, NewPassword),
                (get({InstallerInfo, '$class'})):write(InstallerInfo),
                (get({get({This, weblisketSession}), '$class'})):setUserName(get({This, weblisketSession}), UserName),
                (get({get({This, weblisketSession}), '$class'})):setPassword(get({This, weblisketSession}), NewPassword),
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
            (get({get({This, weblisketSession}), '$class'})):clear(get({This, weblisketSession})),
            throw({'$return', (fun(Target_N68600) -> (get({Target_N68600, '$class'})):intValue(Target_N68600) end)(get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE')))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68655) -> (get({Target_N68655, '$class'})):contains(Target_N68655, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "invalidateSession()", E);
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isSessionOld(This) ->
        try
        try
            case (get({This, role}) =/= undefined) of
                true ->
                TimeCreated = (get({get({This, weblisketSession}), '$class'})):getCreationTime(get({This, weblisketSession})),
                SessionTimout = (get({get({This, role}), '$class'})):getSessionTimeout(get({This, role})),
                Calendar = 'JavaCalendar':getInstance(),
                TimeFirst = ((get({Calendar, '$class'})):getTimeInMillis(Calendar) - SessionTimout),
                case (TimeFirst > TimeCreated) of
                    true ->
                    case (fun(Target_N69194) -> (get({Target_N69194, '$class'})):contains(Target_N69194, get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        StringBuffer = 'StringMaker':new(),
                        (get({StringBuffer, '$class'})):append(StringBuffer, "Session Is Old - Timeout: "),
                        (get({StringBuffer, '$class'})):appendlong(StringBuffer, SessionTimout),
                        (get({StringBuffer, '$class'})):append(StringBuffer, " Eval: "),
                        (get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeFirst),
                        (get({StringBuffer, '$class'})):append(StringBuffer, " > "),
                        (get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeCreated),
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "isSessionOld()");
                        false -> ok
                    end,
                    throw({'$return', (get({true, '$class'})):booleanValue(true)});
                    false -> ok
                end;
                false ->
                case (fun(Target_N68880) -> (get({Target_N68880, '$class'})):contains(Target_N68880, get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Role Is Not In Session", This, "isSessionOld()");
                    false -> ok
                end
            end,
            throw({'$return', (fun(Target_N69552) -> (get({Target_N69552, '$class'})):booleanValue(Target_N69552) end)((get({This, '$class'})):isRarelyUsedSession(This))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69587) -> (get({Target_N69587, '$class'})):contains(Target_N69587, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "isSessionOld()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isRarelyUsedSession(This) ->
        case (get({This, role}) =/= undefined) of
            true ->
            TimeCreated = (get({get({This, weblisketSession}), '$class'})):getCreationTime(get({This, weblisketSession})),
            LastAccess = (get({get({This, weblisketSession}), '$class'})):getLastAccessedTime(get({This, weblisketSession})),
            TimePassed = (get({get({This, role}), '$class'})):getSessionInactivityTimeout(get({This, role})),
            Calendar = 'JavaCalendar':getInstance(),
            TimeFirst = ((get({Calendar, '$class'})):getTimeInMillis(Calendar) - LastAccess),
            case (fun(Target_N70130) -> (get({Target_N70130, '$class'})):contains(Target_N70130, get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "Session Is Rarely Used - Timeout: "),
                (get({StringBuffer, '$class'})):appendlong(StringBuffer, LastAccess),
                (get({StringBuffer, '$class'})):append(StringBuffer, " Eval: "),
                (get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeFirst),
                (get({StringBuffer, '$class'})):append(StringBuffer, " > "),
                (get({StringBuffer, '$class'})):appendlong(StringBuffer, TimePassed),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "isRarelyUsedSession()");
                false -> ok
            end;
            false ->
            case (fun(Target_N69803) -> (get({Target_N69803, '$class'})):contains(Target_N69803, get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Role Is Not In Session", This, "isRarelyUsedSession()");
                false -> ok
            end
        end,
        false.

% throws LicensingException
isRoleValid(This) ->
        try
        try
            (get({This, '$class'})):makeSessionValid(This, get({'BasicUserRoleFactory':getInstance(), 'INSTALLER'}), get({This, userName})),
            throw({'$return', (get({true, '$class'})):booleanValue(true)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70609) -> (get({Target_N70609, '$class'})):contains(Target_N70609, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "isRoleValid()", E);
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
            (get({StringBuffer, '$class'})):append(StringBuffer, "Trying New login<p>"),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set valid role",
            case (fun(Target_N70939) -> (get({Target_N70939, '$class'})):contains(Target_N70939, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "validRole()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
invalidRole(This) ->
        try
        try
            (get({get({This, weblisketSession}), '$class'})):setAuthenticated(get({This, weblisketSession}), false),
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Sorry your username and password is invalid on this page."),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Trying New login<p>"),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set role invalid",
            case (fun(Target_N71330) -> (get({Target_N71330, '$class'})):contains(Target_N71330, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "invalidRole()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isAuthenticationSessionValid(This) ->
        try
        try
            case (fun(Target_N71535) -> (get({Target_N71535, '$class'})):getFromString(Target_N71535, get({This, authenticated})) end)('BooleanUtil':getInstance()) of
                true ->
                Size = (get({get({This, roles}), '$class'})):size(get({This, roles})),
                lists:foreach(fun(Index) ->
                    MustBeOfRole = (get({get({This, roles}), '$class'})):get(get({This, roles}), Index),
                    case ((get({This, sessionUserName}) =/= undefined) andalso (get({get({This, role}), '$class'})):equals(get({This, role}), MustBeOfRole)) of
                        true ->
                        throw({'$return', (get({true, '$class'})):booleanValue(true)});
                        false -> ok
                    end
                end, lists:seq(0, Size - 1)),
                throw({'$return', (get({false, '$class'})):booleanValue(false)});
                false -> ok
            end,
            throw({'$return', (get({false, '$class'})):booleanValue(false)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71941) -> (get({Target_N71941, '$class'})):contains(Target_N71941, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "isAuthenticationSessionValid()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processIfNewLogin(This) ->
        try
        try
            case (fun(Target_N72142) -> (get({Target_N72142, '$class'})):contains(Target_N72142, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Starting for User: ", get({This, userName})]), " Attempt: "]), (get({get({This, weblisketSession}), '$class'})):getAttempts(get({This, weblisketSession}))]), This, "processIfNewLogin()");
                false -> ok
            end,
            case ((((get({This, userName}) =/= undefined) andalso ((get({get({This, userName}), '$class'})):compareTo(get({This, userName}), get({'StringUtil':getInstance(), 'EMPTY_STRING'})) =/= 0)) andalso (get({This, password}) =/= undefined)) andalso ((get({get({This, password}), '$class'})):compareTo(get({This, password}), get({'StringUtil':getInstance(), 'EMPTY_STRING'})) =/= 0)) of
                true ->
                put({local, login}, undefined),
                InstallerInfo = 'InstallerInfo':new(),
                case (get({InstallerInfo, '$class'})):isValid(InstallerInfo, get({This, userName}), get({This, password})) of
                    true ->
                    put({local, login}, get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS')));
                    false ->
                    put({local, login}, get(allbinary_java:static_key('GLOBALS2', 'LOGINFAILED')))
                end,
                case ((get({get({local, login}), '$class'})):compareTo(get({local, login}), get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS'))) =:= 0) of
                    true ->
                    (get({get({This, weblisketSession}), '$class'})):setAttempts(get({This, weblisketSession}), 0),
                    throw({'$return', (get({true, '$class'})):booleanValue(true)});
                    false -> ok
                end,
                (get({This, '$class'})):nextAttempt(This),
                throw({'$return', (get({false, '$class'})):booleanValue(false)});
                false -> ok
            end,
            (get({This, '$class'})):nextAttempt(This),
            throw({'$return', (get({false, '$class'})):booleanValue(false)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72885) -> (get({Target_N72885, '$class'})):contains(Target_N72885, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "processIfNewLogin()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processInvalidation(This) ->
        try
        try
            case (fun(Target_N73086) -> (get({Target_N73086, '$class'})):getFromString(Target_N73086, get({This, timeout})) end)('BooleanUtil':getInstance()) of
                true ->
                (get({This, '$class'})):invalidateSession(This),
                throw({'$return', (get({true, '$class'})):booleanValue(true)});
                false -> ok
            end,
            begin
                (get({get({This, weblisketSession}), '$class'})):setTimeout(get({This, weblisketSession}), get({'BooleanFactory':getInstance(), 'TRUE_STRING'})),
                throw({'$return', (get({false, '$class'})):booleanValue(false)})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73275) -> (get({Target_N73275, '$class'})):contains(Target_N73275, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "isSetToInvalidate()", E);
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
            put({This, request}, (get({get({This, pageContext}), '$class'})):getRequest(get({This, pageContext}))),
            put({This, weblisketSession}, 'BasicWeblisketSession':new(get({This, pageContext}))),
            (get({This, '$class'})):getFormData(This),
            case (fun(Target_N73632) -> (get({Target_N73632, '$class'})):contains(Target_N73632, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Started", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                false -> ok
            end,
            case (get({This, command}) =/= undefined) of
                true ->
                case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'CHANGEPASSWORD'))) =:= 0) of
                    true ->
                    case (fun(Target_N76475) -> (get({Target_N76475, '$class'})):contains(Target_N76475, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Change Password", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                        false -> ok
                    end,
                    case (not (get({This, '$class'})):changePassword(This)) of
                        true ->
                        (fun(Target_N76667) -> (get({Target_N76667, '$class'})):print(Target_N76667, "Password Change Attempt Failed.<p>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                        throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                        false ->
                        (fun(Target_N76613) -> (get({Target_N76613, '$class'})):print(Target_N76613, "Password Changed Successfully.<p>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                        throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false ->
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('WeblisketSessionData', 'INVALIDATESESSION'))) =:= 0) of
                    true ->
                    case (fun(Target_N76338) -> (get({Target_N76338, '$class'})):contains(Target_N76338, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "INVALIDATESESSION", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                        false -> ok
                    end,
                    throw({'$return', (get({This, '$class'})):invalidateSession(This)});
                    false ->
                    case (get({This, '$class'})):isSessionOld(This) of
                        true ->
                        case (get({This, '$class'})):processInvalidation(This) of
                            true ->
                            case (fun(Target_N74146) -> (get({Target_N74146, '$class'})):contains(Target_N74146, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Processing Invalidation", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                                false -> ok
                            end,
                            (fun(Target_N74260) -> (get({Target_N74260, '$class'})):print(Target_N74260, "Please login again.<p>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                            case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                                true ->
                                throw({'$return', get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                            end;
                            false ->
                            case (fun(Target_N73916) -> (get({Target_N73916, '$class'})):contains(Target_N73916, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Preparing session for invalidation", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                                false -> ok
                            end,
                            case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                                true ->
                                throw({'$return', get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                            end
                        end;
                        false -> ok
                    end,
                    case ((((((get({This, userName}) =:= undefined) orelse ((get({get({This, userName}), '$class'})):compareTo(get({This, userName}), get({StringUtil, 'EMPTY_STRING'})) =:= 0))) andalso (((get({This, password}) =:= undefined) orelse ((get({get({This, password}), '$class'})):compareTo(get({This, password}), get({StringUtil, 'EMPTY_STRING'})) =:= 0)))) andalso (get({This, roles}) =/= undefined)) andalso (get({This, '$class'})):isAuthenticationSessionValid(This)) of
                        true ->
                        case (fun(Target_N74621) -> (get({Target_N74621, '$class'})):contains(Target_N74621, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Authenticated session is valid", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                            false -> ok
                        end,
                        case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                            true ->
                            throw({'$return', get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))});
                            false ->
                            throw({'$return', get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))})
                        end;
                        false -> ok
                    end,
                    case (((get({This, userName}) =/= undefined) andalso (get({This, password}) =/= undefined)) andalso (get({This, '$class'})):processIfNewLogin(This)) of
                        true ->
                        case (fun(Target_N75244) -> (get({Target_N75244, '$class'})):contains(Target_N75244, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Processing new login.", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                            false -> ok
                        end,
                        case (get({This, '$class'})):isRoleValid(This) of
                            true ->
                            case (fun(Target_N75626) -> (get({Target_N75626, '$class'})):contains(Target_N75626, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Role is valid - Processing new login", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                                false -> ok
                            end,
                            (fun(Target_N75740) -> (get({Target_N75740, '$class'})):print(Target_N75740, (get({This, '$class'})):validRole(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                            case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                                true ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                                false ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                            end;
                            false ->
                            case (fun(Target_N75377) -> (get({Target_N75377, '$class'})):contains(Target_N75377, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Role is not valid - Processing new login", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                                false -> ok
                            end,
                            (fun(Target_N75491) -> (get({Target_N75491, '$class'})):print(Target_N75491, (get({This, '$class'})):invalidRole(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                            case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                                true ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))})
                            end
                        end;
                        false ->
                        case (fun(Target_N74914) -> (get({Target_N74914, '$class'})):contains(Target_N74914, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Invalid Login", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                            false -> ok
                        end,
                        case ((((get({This, userName}) =/= undefined) andalso ((get({get({This, userName}), '$class'})):compareTo(get({This, userName}), get({'StringUtil':getInstance(), 'EMPTY_STRING'})) =/= 0)) andalso (get({This, password}) =/= undefined)) andalso ((get({get({This, password}), '$class'})):compareTo(get({This, password}), get({'StringUtil':getInstance(), 'EMPTY_STRING'})) =/= 0)) of
                            true ->
                            (fun(Target_N75199) -> (get({Target_N75199, '$class'})):print(Target_N75199, "Sorry your username and/or password is invalid.<p>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                            false -> ok
                        end
                    end,
                    case (fun(Target_N75874) -> (get({Target_N75874, '$class'})):contains(Target_N75874, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        StringBuffer = 'StringMaker':new(),
                        (get({StringBuffer, '$class'})):append(StringBuffer, "Major authentication error - userName: "),
                        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, userName})),
                        (get({StringBuffer, '$class'})):append(StringBuffer, " Password: "),
                        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, password})),
                        (get({StringBuffer, '$class'})):append(StringBuffer, " Command: "),
                        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, command})),
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                        false -> ok
                    end,
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                        true ->
                        throw({'$return', get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                        false ->
                        throw({'$return', get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                    end
                end
                end;
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

