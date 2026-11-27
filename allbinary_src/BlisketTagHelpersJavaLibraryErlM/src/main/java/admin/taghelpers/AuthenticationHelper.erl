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
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import javax.servlet.jsp.tagext.TagSupport
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.role.BasicUserRole
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.business.user.role.UserRoleFactory
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.data.tables.user.UserEntityInterface
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.java.bool.BooleanUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AuthenticationHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, authenticated, undefined),
    allbinary_java:init_field(This, sessionUserName, undefined),
    allbinary_java:init_field(This, role, undefined),
    allbinary_java:init_field(This, timeout, undefined),
    allbinary_java:init_field(This, attemptsInteger, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(PageContext, 'HttpServletRequest')), '$ctor_N66632'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66514} -> apply(?MODULE, AllBinaryCtor_N66514, [This, HashMap, PageContext]);
        false ->
        '$init'(This, HashMap, (erlang:get({PageContext, '$class'})):getRequest(PageContext))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66632'(This, HashMap, HttpServletRequest) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, HttpServletRequest)),
        (erlang:get({This, '$class'})):getFormData(This),
        case (fun(Target_N66709) -> (erlang:get({Target_N66709, '$class'})):contains(Target_N66709, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66768) -> (erlang:get({Target_N66768, '$class'})):putF(Target_N66768, (erlang:get({This, '$class'})):outputSessionInfo(This), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.


% throws Exception
getFormData(This) ->
        erlang:put({This, authenticated}, (fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):getAuthentication(Target_N66915) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, sessionUserName}, (fun(Target_N66954) -> (erlang:get({Target_N66954, '$class'})):getUserName(Target_N66954) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, role}, (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):getRole(Target_N66993) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, attemptsInteger}, (fun(Target_N67032) -> (erlang:get({Target_N67032, '$class'})):getAttempts(Target_N67032) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, timeout}, (fun(Target_N67071) -> (erlang:get({Target_N67071, '$class'})):getTimeout(Target_N67071) end)(erlang:get({This, weblisketSession}))).

% throws Exception
invalidateSession(This) ->
        try
        try
            (fun(Target_N67139) -> (erlang:get({Target_N67139, '$class'})):clear(Target_N67139) end)(erlang:get({This, weblisketSession})),
            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67213) -> (erlang:get({Target_N67213, '$class'})):contains(Target_N67213, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67272) -> (erlang:get({Target_N67272, '$class'})):put(Target_N67272, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "invalidateSession()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isSessionOld(This) ->
        try
        case (erlang:get({This, role}) =/= undefined) of
            true ->
            TimeCreated = (fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):getCreationTime(Target_N67546) end)(erlang:get({This, weblisketSession})),
            SessionTimout = (fun(Target_N67588) -> (erlang:get({Target_N67588, '$class'})):getSessionTimeout(Target_N67588) end)(erlang:get({This, role})),
            Calendar = 'JavaCalendar':getInstance(),
            TimeFirst = ((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar) - SessionTimout),
            case (TimeFirst > TimeCreated) of
                true ->
                case (fun(Target_N67746) -> (erlang:get({Target_N67746, '$class'})):contains(Target_N67746, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Session Is Old - Timeout: "),
                    (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, SessionTimout),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Eval: "),
                    (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeFirst),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " > "),
                    (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeCreated),
                    (fun(Target_N68018) -> (erlang:get({Target_N68018, '$class'})):putF(Target_N68018, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "isSessionOld()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', true});
                false -> ok
            end;
            false ->
            case (fun(Target_N67432) -> (erlang:get({Target_N67432, '$class'})):contains(Target_N67432, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67491) -> (erlang:get({Target_N67491, '$class'})):putF(Target_N67491, "Role Is Not In Session", This, "isSessionOld()") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        (erlang:get({This, '$class'})):isRarelyUsedSession(This)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isRarelyUsedSession(This) ->
        case (erlang:get({This, role}) =/= undefined) of
            true ->
            TimeCreated = (fun(Target_N68282) -> (erlang:get({Target_N68282, '$class'})):getCreationTime(Target_N68282) end)(erlang:get({This, weblisketSession})),
            LastAccess = (fun(Target_N68324) -> (erlang:get({Target_N68324, '$class'})):getLastAccessedTime(Target_N68324) end)(erlang:get({This, weblisketSession})),
            InactivityAllowed = (fun(Target_N68366) -> (erlang:get({Target_N68366, '$class'})):getSessionInactivityTimeout(Target_N68366) end)(erlang:get({This, role})),
            Calendar = 'JavaCalendar':getInstance(),
            TimeFirst = ((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar) - LastAccess),
            case (fun(Target_N68495) -> (erlang:get({Target_N68495, '$class'})):contains(Target_N68495, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Session Is Rarely Used - Timeout: "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, LastAccess),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Eval: "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TimeFirst),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " > "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, InactivityAllowed),
                (fun(Target_N68767) -> (erlang:get({Target_N68767, '$class'})):putF(Target_N68767, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "isRarelyUsedSession()") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            case (fun(Target_N68168) -> (erlang:get({Target_N68168, '$class'})):contains(Target_N68168, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68227) -> (erlang:get({Target_N68227, '$class'})):putF(Target_N68227, "Role Is Not In Session", This, "isRarelyUsedSession()") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        false.

validRole(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Trying New login<p/>"),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set valid role",
            case (fun(Target_N69017) -> (erlang:get({Target_N69017, '$class'})):contains(Target_N69017, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69076) -> (erlang:get({Target_N69076, '$class'})):put(Target_N69076, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "validRole()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

invalidRole(This) ->
        try
        try
            (fun(Target_N69211) -> (erlang:get({Target_N69211, '$class'})):setAuthenticated(Target_N69211, false) end)(erlang:get({This, weblisketSession})),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Sorry your username and password is invalid on this page. "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Trying New login<p/>"),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set role invalid",
            case (fun(Target_N69397) -> (erlang:get({Target_N69397, '$class'})):contains(Target_N69397, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69456) -> (erlang:get({Target_N69456, '$class'})):put(Target_N69456, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "invalidRole()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isAuthenticated(This) ->
        try
        case (fun(Target_N69583) -> (erlang:get({Target_N69583, '$class'})):getFromString(Target_N69583, erlang:get({This, authenticated})) end)('BooleanUtil':getInstance()) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isAuthenticationSessionValid(This, Roles) ->
        try
        try
            case (erlang:get({This, role}) =/= undefined) of
                true ->
                case (erlang:get({This, '$class'})):isAuthenticated(This) of
                    true ->
                    case (erlang:get({This, sessionUserName}) =/= undefined) of
                        true ->
                        BasicUserRole = (fun(Target_N69887) -> (erlang:get({Target_N69887, '$class'})):getBasicUserRole(Target_N69887) end)(erlang:get({This, role})),
                        BasicUserRoleArray = (erlang:get({Roles, '$class'})):toArray(Roles),
                        Size = array:size(BasicUserRoleArray),
                        lists:foreach(fun(Index) ->
                            MustBeOfRole = array:get(Index, BasicUserRoleArray),
                            case (erlang:get({BasicUserRole, '$class'})):equals(BasicUserRole, MustBeOfRole) of
                                true ->
                                case (erlang:get({BasicUserRole, '$class'})):equals(BasicUserRole, erlang:get({'UserRoleFactory':getInstance(), 'CUSTOMER'})) of
                                    true ->
                                    UserEntityInterface = 'UserEntityFactory':getInstance(),
                                    UserInterface = (erlang:get({UserEntityInterface, '$class'})):getUser(UserEntityInterface, erlang:get({This, sessionUserName})),
                                    case (not (fun(Target_N70283) -> (erlang:get({Target_N70283, '$class'})):booleanValue(Target_N70283) end)((erlang:get({UserInterface, '$class'})):isSessionValid(UserInterface))) of
                                        true ->
                                        throw({'$return', false});
                                        false -> ok
                                    end;
                                    false -> ok
                                end,
                                throw({'$return', true});
                                false -> ok
                            end
                        end, lists:seq(0, Size - 1));
                        false -> ok
                    end,
                    throw({'$return', false});
                    false -> ok
                end;
                false ->
                case (fun(Target_N69727) -> (erlang:get({Target_N69727, '$class'})):contains(Target_N69727, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69786) -> (erlang:get({Target_N69786, '$class'})):putF(Target_N69786, "Role Is Not In Session", This, "isAuthenticationSessionValid()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70496) -> (erlang:get({Target_N70496, '$class'})):contains(Target_N70496, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70555) -> (erlang:get({Target_N70555, '$class'})):put(Target_N70555, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "isAuthenticatedSessionValid()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

nextAttempt(This) ->
        case ((erlang:get({This, attemptsInteger}) =/= undefined) andalso ((fun(Target_N70737) -> (erlang:get({Target_N70737, '$class'})):intValue(Target_N70737) end)(erlang:get({This, attemptsInteger})) > 0)) of
            true ->
            (fun(Target_N70822) -> (erlang:get({Target_N70822, '$class'})):setAttempts(Target_N70822, ((fun(Target_N70859) -> (erlang:get({Target_N70859, '$class'})):intValue(Target_N70859) end)(erlang:get({This, attemptsInteger})) + 1)) end)(erlang:get({This, weblisketSession}));
            false ->
            (fun(Target_N70770) -> (erlang:get({Target_N70770, '$class'})):setAttempts(Target_N70770, 1) end)(erlang:get({This, weblisketSession}))
        end.

processIfNewLogin(This, UserName, Password) when (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        try
        try
            case (fun(Target_N70927) -> (erlang:get({Target_N70927, '$class'})):contains(Target_N70927, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70986) -> (erlang:get({Target_N70986, '$class'})):putF(Target_N70986, allbinary_java:string_concat(["Starting: ", UserName]), This, "processIfNewLogin()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case ((((UserName =/= undefined) andalso ((erlang:get({UserName, '$class'})):compareTo(UserName, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) =/= 0)) andalso (Password =/= undefined)) andalso ((erlang:get({Password, '$class'})):compareTo(Password, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N70908', login}, undefined),
                UserEntityInterface = 'UserEntityFactory':getInstance(),
                erlang:put({local, ?MODULE, 'N70908', login}, (erlang:get({UserEntityInterface, '$class'})):login(UserEntityInterface, UserName, Password)),
                case ((fun(Target_N71328) -> (erlang:get({Target_N71328, '$class'})):compareTo(Target_N71328, erlang:get(allbinary_java:static_key('GLOBALS2', 'LOGINSUCCESS'))) end)(erlang:get({local, ?MODULE, 'N70908', login})) =:= 0) of
                    true ->
                    UserInterface = (erlang:get({UserEntityInterface, '$class'})):getUser(UserEntityInterface, UserName),
                    case (fun(Target_N71430) -> (erlang:get({Target_N71430, '$class'})):booleanValue(Target_N71430) end)((erlang:get({UserInterface, '$class'})):isSessionValid(UserInterface)) of
                        true ->
                        (fun(Target_N71462) -> (erlang:get({Target_N71462, '$class'})):setAttempts(Target_N71462, 0) end)(erlang:get({This, weblisketSession})),
                        throw({'$return', true});
                        false -> ok
                    end;
                    false -> ok
                end,
                (erlang:get({This, '$class'})):nextAttempt(This),
                throw({'$return', false});
                false -> ok
            end,
            (erlang:get({This, '$class'})):nextAttempt(This),
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71622) -> (erlang:get({Target_N71622, '$class'})):contains(Target_N71622, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71681) -> (erlang:get({Target_N71681, '$class'})):put(Target_N71681, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "processIfNewLogin()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processIfNewLogin(This, Argument1, Argument2) ->
    'TagHelper':processIfNewLogin(This, Argument1, Argument2).

processInvalidation(This) ->
        try
        try
            case (fun(Target_N71861) -> (erlang:get({Target_N71861, '$class'})):getFromString(Target_N71861, erlang:get({This, timeout})) end)('BooleanUtil':getInstance()) of
                true ->
                (erlang:get({This, '$class'})):invalidateSession(This),
                throw({'$return', true});
                false -> ok
            end,
            begin
                (fun(Target_N71950) -> (erlang:get({Target_N71950, '$class'})):setTimeout(Target_N71950, erlang:get({'BooleanFactory':getInstance(), 'TRUE_STRING'})) end)(erlang:get({This, weblisketSession})),
                throw({'$return', false})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72034) -> (erlang:get({Target_N72034, '$class'})):contains(Target_N72034, erlang:get({'LogConfigTypeFactory':getInstance(), 'AUTHENTICATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72093) -> (erlang:get({Target_N72093, '$class'})):put(Target_N72093, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "processInvalidation()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

outputSessionInfo(This) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            TimeCreated = (fun(Target_N72287) -> (erlang:get({Target_N72287, '$class'})):getCreationTime(Target_N72287) end)(erlang:get({This, weblisketSession})),
            StringBuffer = 'StringMaker':new(),
            LastAccess = (fun(Target_N72368) -> (erlang:get({Target_N72368, '$class'})):getLastAccessedTime(Target_N72368) end)(erlang:get({This, weblisketSession})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Time Since Last Access: ", (((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar) - LastAccess))]), "<br/>\n"])),
            case (erlang:get({This, role}) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Auth: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, authenticated})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " UserName: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, sessionUserName})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Role: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72703) -> (erlang:get({Target_N72703, '$class'})):toString(Target_N72703) end)(erlang:get({This, role}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>\n"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Time Left: "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, trunc((((fun(Target_N72810) -> (erlang:get({Target_N72810, '$class'})):getSessionTimeout(Target_N72810) end)(erlang:get({This, role})) - (((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar) - TimeCreated)))))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>\n"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Inactivity Time Allowed: "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, trunc((fun(Target_N72941) -> (erlang:get({Target_N72941, '$class'})):getSessionTimeout(Target_N72941) end)(erlang:get({This, role})))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>\n"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Inactivity Time Allowed: "),
                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, trunc((fun(Target_N73037) -> (erlang:get({Target_N73037, '$class'})):getSessionInactivityTimeout(Target_N73037) end)(erlang:get({This, role})))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>\n");
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Role Is Not Set<br/>\n")
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', "Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRole(This) ->
        erlang:get({This, role}).

