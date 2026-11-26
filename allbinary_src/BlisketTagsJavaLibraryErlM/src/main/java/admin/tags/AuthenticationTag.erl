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
% import java.lang.reflect.Method
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.JspTagException
% import javax.servlet.jsp.tagext.TagSupport
% import admin.taghelpers.AuthenticationHelperFactory
% import admin.taghelpers.AuthenticationRequestHelperFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.CustomTagSupport
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AuthenticationTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTagSupport']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTagSupport', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, password, undefined),
    allbinary_java:init_field(This, newPassword, undefined),
    allbinary_java:init_field(This, roles, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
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
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({This, userName}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        erlang:put({This, password}, erlang:get({StringUtil, 'EMPTY_STRING'})).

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

% throws LicensingException
changePassword(This) ->
        try
        try
            AnyType = (fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):getInstance(Target_N66940, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationRequestHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "changePassword", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
newPassword(This) ->
        try
        try
            AnyType = (fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):getInstance(Target_N67446, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationRequestHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "newPassword", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
invalidateSession(This) ->
        try
        try
            AnyType = (fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):getInstance(Target_N67952, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "invalidateSession", undefined),
            ResultInteger = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({ResultInteger, '$class'})):intValue(ResultInteger)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isSessionOld(This) ->
        try
        try
            AnyType = (fun(Target_N68470) -> (erlang:get({Target_N68470, '$class'})):getInstance(Target_N68470, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "isSessionOld", undefined),
            ResultBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isRoleValid(This) ->
        try
        try
            AnyType = (fun(Target_N68976) -> (erlang:get({Target_N68976, '$class'})):getInstance(Target_N68976, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationRequestHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            MethodParams = array:from_list([erlang:get({erlang:get({This, userName}), '$class'}), erlang:get({erlang:get({This, password}), '$class'}), erlang:get({erlang:get({This, roles}), '$class'})]),
            Method = 'Class':getMethod(AddressHelperClass, "isRoleValid", MethodParams),
            MethodArgs = array:from_list([erlang:get({This, userName}), erlang:get({This, password}), erlang:get({This, roles})]),
            ResultBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, MethodArgs),
            throw({'$return', (erlang:get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
validRole(This) ->
        try
        try
            AnyType = (fun(Target_N69660) -> (erlang:get({Target_N69660, '$class'})):getInstance(Target_N69660, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "validRole", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
invalidRole(This) ->
        try
        try
            AnyType = (fun(Target_N70197) -> (erlang:get({Target_N70197, '$class'})):getInstance(Target_N70197, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "invalidRole", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isAuthenticationSessionValid(This) ->
        try
        try
            AnyType = (fun(Target_N70734) -> (erlang:get({Target_N70734, '$class'})):getInstance(Target_N70734, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            MethodParams = array:from_list([erlang:get({erlang:get({This, roles}), '$class'})]),
            Method = 'Class':getMethod(AddressHelperClass, "isAuthenticationSessionValid", MethodParams),
            MethodArgs = array:from_list([erlang:get({This, roles})]),
            ResultBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, MethodArgs),
            throw({'$return', (erlang:get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processIfNewLogin(This) ->
        try
        try
            AnyType = (fun(Target_N71358) -> (erlang:get({Target_N71358, '$class'})):getInstance(Target_N71358, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            MethodParams = array:from_list([erlang:get({erlang:get({This, userName}), '$class'}), erlang:get({erlang:get({This, password}), '$class'})]),
            Method = 'Class':getMethod(HelperClass, "processIfNewLogin", MethodParams),
            MethodArgs = array:from_list([erlang:get({This, userName}), erlang:get({This, password})]),
            ResultBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, MethodArgs),
            throw({'$return', (erlang:get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processInvalidation(This) ->
        try
        try
            AnyType = (fun(Target_N72012) -> (erlang:get({Target_N72012, '$class'})):getInstance(Target_N72012, erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "processInvalidation", undefined),
            ResultBoolean = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (erlang:get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            StringUtil = 'StringUtil':getInstance(),
            case (fun(Target_N72560) -> (erlang:get({Target_N72560, '$class'})):contains(Target_N72560, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                Request = (fun(Target_N72630) -> (erlang:get({Target_N72630, '$class'})):getRequest(Target_N72630) end)(erlang:get({This, pageContext})),
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Request URI: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Request, '$class'})):getRequestURI(Request)),
                (fun(Target_N72782) -> (erlang:get({Target_N72782, '$class'})):putF(Target_N72782, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (erlang:get({This, command}) =/= undefined) of
                true ->
                erlang:put({This, propertiesHashMap}, (fun(Target_N72888) -> (erlang:get({Target_N72888, '$class'})):createHashMap(Target_N72888) end)('StdUtil':getInstance())),
                case ((fun(Target_N72925) -> (erlang:get({Target_N72925, '$class'})):compareTo(Target_N72925, erlang:get(allbinary_java:static_key('GLOBALS2', 'NEWPASSWORD'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case (fun(Target_N75770) -> (erlang:get({Target_N75770, '$class'})):contains(Target_N75770, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N75829) -> (erlang:get({Target_N75829, '$class'})):putF(Target_N75829, "New Password", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    case (not (erlang:get({This, '$class'})):newPassword(This)) of
                        true ->
                        (fun(Target_N75959) -> (erlang:get({Target_N75959, '$class'})):print(Target_N75959, "New Password Request Failed.<p/>") end)((fun(Target_N75966) -> (erlang:get({Target_N75966, '$class'})):getOut(Target_N75966) end)(erlang:get({This, pageContext}))),
                        throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                        false ->
                        (fun(Target_N75905) -> (erlang:get({Target_N75905, '$class'})):print(Target_N75905, "New Password Was Sent.<p/>") end)((fun(Target_N75912) -> (erlang:get({Target_N75912, '$class'})):getOut(Target_N75912) end)(erlang:get({This, pageContext}))),
                        throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false ->
                    case ((fun(Target_N72975) -> (erlang:get({Target_N72975, '$class'})):compareTo(Target_N72975, erlang:get(allbinary_java:static_key('GLOBALS2', 'CHANGEPASSWORD'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case (fun(Target_N75523) -> (erlang:get({Target_N75523, '$class'})):contains(Target_N75523, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N75582) -> (erlang:get({Target_N75582, '$class'})):putF(Target_N75582, "Change Password", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    case (not (erlang:get({This, '$class'})):changePassword(This)) of
                        true ->
                        (fun(Target_N75712) -> (erlang:get({Target_N75712, '$class'})):print(Target_N75712, "Password Change Attempt Failed.<p/>") end)((fun(Target_N75719) -> (erlang:get({Target_N75719, '$class'})):getOut(Target_N75719) end)(erlang:get({This, pageContext}))),
                        throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                        false ->
                        (fun(Target_N75658) -> (erlang:get({Target_N75658, '$class'})):print(Target_N75658, "Password Changed Successfully.<p/>") end)((fun(Target_N75665) -> (erlang:get({Target_N75665, '$class'})):getOut(Target_N75665) end)(erlang:get({This, pageContext}))),
                        throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false ->
                    case ((fun(Target_N73025) -> (erlang:get({Target_N73025, '$class'})):compareTo(Target_N73025, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'INVALIDATESESSION'))) end)(erlang:get({This, command})) =:= 0) of
                    true ->
                    case (fun(Target_N75389) -> (erlang:get({Target_N75389, '$class'})):contains(Target_N75389, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N75448) -> (erlang:get({Target_N75448, '$class'})):putF(Target_N75448, "INVALIDATESESSION", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    throw({'$return', (erlang:get({This, '$class'})):invalidateSession(This)});
                    false ->
                    case (erlang:get({This, '$class'})):isSessionOld(This) of
                        true ->
                        case (erlang:get({This, '$class'})):processInvalidation(This) of
                            true ->
                            case (fun(Target_N73341) -> (erlang:get({Target_N73341, '$class'})):contains(Target_N73341, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N73400) -> (erlang:get({Target_N73400, '$class'})):putF(Target_N73400, "Processing Invalidation", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            (fun(Target_N73452) -> (erlang:get({Target_N73452, '$class'})):print(Target_N73452, "Please login again.<p>") end)((fun(Target_N73459) -> (erlang:get({Target_N73459, '$class'})):getOut(Target_N73459) end)(erlang:get({This, pageContext}))),
                            case ((fun(Target_N73495) -> (erlang:get({Target_N73495, '$class'})):compareTo(Target_N73495, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                            end;
                            false ->
                            case (fun(Target_N73114) -> (erlang:get({Target_N73114, '$class'})):contains(Target_N73114, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N73173) -> (erlang:get({Target_N73173, '$class'})):putF(Target_N73173, "Preparing session for invalidation", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            case ((fun(Target_N73229) -> (erlang:get({Target_N73229, '$class'})):compareTo(Target_N73229, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                            end
                        end;
                        false -> ok
                    end,
                    case ((((((erlang:get({This, userName}) =:= undefined) orelse ((fun(Target_N73652) -> (erlang:get({Target_N73652, '$class'})):compareTo(Target_N73652, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, userName})) =:= 0))) andalso (((erlang:get({This, password}) =:= undefined) orelse ((fun(Target_N73727) -> (erlang:get({Target_N73727, '$class'})):compareTo(Target_N73727, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, password})) =:= 0)))) andalso (erlang:get({This, roles}) =/= undefined)) andalso (erlang:get({This, '$class'})):isAuthenticationSessionValid(This)) of
                        true ->
                        case (fun(Target_N73813) -> (erlang:get({Target_N73813, '$class'})):contains(Target_N73813, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N73872) -> (erlang:get({Target_N73872, '$class'})):putF(Target_N73872, "Authenticated session is valid", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case ((fun(Target_N73928) -> (erlang:get({Target_N73928, '$class'})):compareTo(Target_N73928, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                            true ->
                            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))});
                            false ->
                            throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))})
                        end;
                        false -> ok
                    end,
                    case (((erlang:get({This, userName}) =/= undefined) andalso (erlang:get({This, password}) =/= undefined)) andalso (erlang:get({This, '$class'})):processIfNewLogin(This)) of
                        true ->
                        case (fun(Target_N74414) -> (erlang:get({Target_N74414, '$class'})):contains(Target_N74414, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N74473) -> (erlang:get({Target_N74473, '$class'})):putF(Target_N74473, "Processing new login.", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case (erlang:get({This, '$class'})):isRoleValid(This) of
                            true ->
                            case (fun(Target_N74790) -> (erlang:get({Target_N74790, '$class'})):contains(Target_N74790, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N74849) -> (erlang:get({Target_N74849, '$class'})):putF(Target_N74849, "Role is valid - Processing new login", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            (fun(Target_N74901) -> (erlang:get({Target_N74901, '$class'})):print(Target_N74901, (erlang:get({This, '$class'})):validRole(This)) end)((fun(Target_N74908) -> (erlang:get({Target_N74908, '$class'})):getOut(Target_N74908) end)(erlang:get({This, pageContext}))),
                            case ((fun(Target_N74944) -> (erlang:get({Target_N74944, '$class'})):compareTo(Target_N74944, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                            end;
                            false ->
                            case (fun(Target_N74544) -> (erlang:get({Target_N74544, '$class'})):contains(Target_N74544, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N74603) -> (erlang:get({Target_N74603, '$class'})):putF(Target_N74603, "Role is not valid - Processing new login", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            (fun(Target_N74655) -> (erlang:get({Target_N74655, '$class'})):print(Target_N74655, (erlang:get({This, '$class'})):invalidRole(This)) end)((fun(Target_N74662) -> (erlang:get({Target_N74662, '$class'})):getOut(Target_N74662) end)(erlang:get({This, pageContext}))),
                            case ((fun(Target_N74698) -> (erlang:get({Target_N74698, '$class'})):compareTo(Target_N74698, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                                true ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', erlang:get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))})
                            end
                        end;
                        false ->
                        case (fun(Target_N74103) -> (erlang:get({Target_N74103, '$class'})):contains(Target_N74103, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N74162) -> (erlang:get({Target_N74162, '$class'})):putF(Target_N74162, "Invalid Login", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case ((((erlang:get({This, userName}) =/= undefined) andalso ((fun(Target_N74249) -> (erlang:get({Target_N74249, '$class'})):compareTo(Target_N74249, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, userName})) =/= 0)) andalso (erlang:get({This, password}) =/= undefined)) andalso ((fun(Target_N74317) -> (erlang:get({Target_N74317, '$class'})):compareTo(Target_N74317, erlang:get({StringUtil, 'EMPTY_STRING'})) end)(erlang:get({This, password})) =/= 0)) of
                            true ->
                            (fun(Target_N74369) -> (erlang:get({Target_N74369, '$class'})):print(Target_N74369, "Sorry your username and/or password is invalid.<p/>") end)((fun(Target_N74376) -> (erlang:get({Target_N74376, '$class'})):getOut(Target_N74376) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end
                    end,
                    case (fun(Target_N75035) -> (erlang:get({Target_N75035, '$class'})):contains(Target_N75035, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N75094) -> (erlang:get({Target_N75094, '$class'})):putF(Target_N75094, (fun(Target_N75114) -> (erlang:get({Target_N75114, '$class'})):toString(Target_N75114) end)((fun(Target_N75121) -> (erlang:get({Target_N75121, '$class'})):append(Target_N75121, erlang:get({This, command})) end)((fun(Target_N75128) -> (erlang:get({Target_N75128, '$class'})):append(Target_N75128, " Command: ") end)((fun(Target_N75135) -> (erlang:get({Target_N75135, '$class'})):append(Target_N75135, erlang:get({This, password})) end)((fun(Target_N75142) -> (erlang:get({Target_N75142, '$class'})):append(Target_N75142, " Password: ") end)((fun(Target_N75149) -> (erlang:get({Target_N75149, '$class'})):append(Target_N75149, erlang:get({This, userName})) end)((fun(Target_N75156) -> (erlang:get({Target_N75156, '$class'})):append(Target_N75156, "Major authentication error - userName: ") end)('StringMaker':new()))))))), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    case ((fun(Target_N75277) -> (erlang:get({Target_N75277, '$class'})):compareTo(Target_N75277, erlang:get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) end)(erlang:get({This, command})) =:= 0) of
                        true ->
                        throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                        false ->
                        throw({'$return', erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                    end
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

