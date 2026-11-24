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
    put({This, logUtil}, 'LogUtil':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CustomTagSupport':'$init'(This),
    init_fields(This),
        StringUtil = 'StringUtil':getInstance(),
        put({This, userName}, get({StringUtil, 'EMPTY_STRING'})),
        put({This, password}, get({StringUtil, 'EMPTY_STRING'})).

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

% throws LicensingException
changePassword(This) ->
        try
        try
            AnyType = (fun(Target_N66940) -> (get({Target_N66940, '$class'})):getInstance(Target_N66940, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationRequestHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "changePassword", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
newPassword(This) ->
        try
        try
            AnyType = (fun(Target_N67446) -> (get({Target_N67446, '$class'})):getInstance(Target_N67446, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationRequestHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "newPassword", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
invalidateSession(This) ->
        try
        try
            AnyType = (fun(Target_N67952) -> (get({Target_N67952, '$class'})):getInstance(Target_N67952, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "invalidateSession", undefined),
            ResultInteger = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({ResultInteger, '$class'})):intValue(ResultInteger)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isSessionOld(This) ->
        try
        try
            AnyType = (fun(Target_N68470) -> (get({Target_N68470, '$class'})):getInstance(Target_N68470, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            HelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "isSessionOld", undefined),
            ResultBoolean = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isRoleValid(This) ->
        try
        try
            AnyType = (fun(Target_N68976) -> (get({Target_N68976, '$class'})):getInstance(Target_N68976, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationRequestHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            MethodParams = array:from_list([get({get({This, userName}), '$class'}), get({get({This, password}), '$class'}), get({get({This, roles}), '$class'})]),
            Method = 'Class':getMethod(AddressHelperClass, "isRoleValid", MethodParams),
            MethodArgs = array:from_list([get({This, userName}), get({This, password}), get({This, roles})]),
            ResultBoolean = (get({Method, '$class'})):invoke(Method, AnyType, MethodArgs),
            throw({'$return', (get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
validRole(This) ->
        try
        try
            AnyType = (fun(Target_N69660) -> (get({Target_N69660, '$class'})):getInstance(Target_N69660, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "validRole", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
invalidRole(This) ->
        try
        try
            AnyType = (fun(Target_N70197) -> (get({Target_N70197, '$class'})):getInstance(Target_N70197, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "invalidRole", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
isAuthenticationSessionValid(This) ->
        try
        try
            AnyType = (fun(Target_N70734) -> (get({Target_N70734, '$class'})):getInstance(Target_N70734, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            MethodParams = array:from_list([get({get({This, roles}), '$class'})]),
            Method = 'Class':getMethod(AddressHelperClass, "isAuthenticationSessionValid", MethodParams),
            MethodArgs = array:from_list([get({This, roles})]),
            ResultBoolean = (get({Method, '$class'})):invoke(Method, AnyType, MethodArgs),
            throw({'$return', (get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processIfNewLogin(This) ->
        try
        try
            AnyType = (fun(Target_N71358) -> (get({Target_N71358, '$class'})):getInstance(Target_N71358, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            HelperClass = get({AnyType, '$class'}),
            MethodParams = array:from_list([get({get({This, userName}), '$class'}), get({get({This, password}), '$class'})]),
            Method = 'Class':getMethod(HelperClass, "processIfNewLogin", MethodParams),
            MethodArgs = array:from_list([get({This, userName}), get({This, password})]),
            ResultBoolean = (get({Method, '$class'})):invoke(Method, AnyType, MethodArgs),
            throw({'$return', (get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
processInvalidation(This) ->
        try
        try
            AnyType = (fun(Target_N72012) -> (get({Target_N72012, '$class'})):getInstance(Target_N72012, get({This, propertiesHashMap}), get({This, pageContext})) end)('AuthenticationHelperFactory':new()),
            AddressHelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "processInvalidation", undefined),
            ResultBoolean = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', (get({ResultBoolean, '$class'})):booleanValue(ResultBoolean)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            StringUtil = 'StringUtil':getInstance(),
            case (fun(Target_N72560) -> (get({Target_N72560, '$class'})):contains(Target_N72560, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                Request = (get({get({This, pageContext}), '$class'})):getRequest(get({This, pageContext})),
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, " Request URI: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({Request, '$class'})):getRequestURI(Request)),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                false -> ok
            end,
            case (get({This, command}) =/= undefined) of
                true ->
                put({This, propertiesHashMap}, (fun(Target_N72888) -> (get({Target_N72888, '$class'})):createHashMap(Target_N72888) end)('StdUtil':getInstance())),
                case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'NEWPASSWORD'))) =:= 0) of
                    true ->
                    case (fun(Target_N75770) -> (get({Target_N75770, '$class'})):contains(Target_N75770, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "New Password", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                        false -> ok
                    end,
                    case (not (get({This, '$class'})):newPassword(This)) of
                        true ->
                        (fun(Target_N75959) -> (get({Target_N75959, '$class'})):print(Target_N75959, "New Password Request Failed.<p/>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                        throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                        false ->
                        (fun(Target_N75905) -> (get({Target_N75905, '$class'})):print(Target_N75905, "New Password Was Sent.<p/>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                        throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false ->
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'CHANGEPASSWORD'))) =:= 0) of
                    true ->
                    case (fun(Target_N75523) -> (get({Target_N75523, '$class'})):contains(Target_N75523, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Change Password", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                        false -> ok
                    end,
                    case (not (get({This, '$class'})):changePassword(This)) of
                        true ->
                        (fun(Target_N75712) -> (get({Target_N75712, '$class'})):print(Target_N75712, "Password Change Attempt Failed.<p/>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                        throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                        false ->
                        (fun(Target_N75658) -> (get({Target_N75658, '$class'})):print(Target_N75658, "Password Changed Successfully.<p/>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                        throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                    end;
                    false ->
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('WeblisketSessionData', 'INVALIDATESESSION'))) =:= 0) of
                    true ->
                    case (fun(Target_N75389) -> (get({Target_N75389, '$class'})):contains(Target_N75389, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
                            case (fun(Target_N73341) -> (get({Target_N73341, '$class'})):contains(Target_N73341, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Processing Invalidation", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                                false -> ok
                            end,
                            (fun(Target_N73452) -> (get({Target_N73452, '$class'})):print(Target_N73452, "Please login again.<p>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                            case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                                true ->
                                throw({'$return', get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                            end;
                            false ->
                            case (fun(Target_N73114) -> (get({Target_N73114, '$class'})):contains(Target_N73114, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
                        case (fun(Target_N73813) -> (get({Target_N73813, '$class'})):contains(Target_N73813, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
                        case (fun(Target_N74414) -> (get({Target_N74414, '$class'})):contains(Target_N74414, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Processing new login.", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                            false -> ok
                        end,
                        case (get({This, '$class'})):isRoleValid(This) of
                            true ->
                            case (fun(Target_N74790) -> (get({Target_N74790, '$class'})):contains(Target_N74790, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Role is valid - Processing new login", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                                false -> ok
                            end,
                            (fun(Target_N74901) -> (get({Target_N74901, '$class'})):print(Target_N74901, (get({This, '$class'})):validRole(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                            case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                                true ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))});
                                false ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))})
                            end;
                            false ->
                            case (fun(Target_N74544) -> (get({Target_N74544, '$class'})):contains(Target_N74544, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Role is not valid - Processing new login", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                                false -> ok
                            end,
                            (fun(Target_N74655) -> (get({Target_N74655, '$class'})):print(Target_N74655, (get({This, '$class'})):invalidRole(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                            case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                                true ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'SKIP_BODY'))});
                                false ->
                                throw({'$return', get(allbinary_java:static_key('CustomTagSupport', 'EVAL_BODY_INCLUDE'))})
                            end
                        end;
                        false ->
                        case (fun(Target_N74103) -> (get({Target_N74103, '$class'})):contains(Target_N74103, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Invalid Login", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                            false -> ok
                        end,
                        case ((((get({This, userName}) =/= undefined) andalso ((get({get({This, userName}), '$class'})):compareTo(get({This, userName}), get({StringUtil, 'EMPTY_STRING'})) =/= 0)) andalso (get({This, password}) =/= undefined)) andalso ((get({get({This, password}), '$class'})):compareTo(get({This, password}), get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                            true ->
                            (fun(Target_N74369) -> (get({Target_N74369, '$class'})):print(Target_N74369, "Sorry your username and/or password is invalid.<p/>") end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                            false -> ok
                        end
                    end,
                    case (fun(Target_N75035) -> (get({Target_N75035, '$class'})):contains(Target_N75035, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N75114) -> (get({Target_N75114, '$class'})):toString(Target_N75114) end)((fun(Target_N75121) -> (get({Target_N75121, '$class'})):append(Target_N75121, get({This, command})) end)((fun(Target_N75128) -> (get({Target_N75128, '$class'})):append(Target_N75128, " Command: ") end)((fun(Target_N75135) -> (get({Target_N75135, '$class'})):append(Target_N75135, get({This, password})) end)((fun(Target_N75142) -> (get({Target_N75142, '$class'})):append(Target_N75142, " Password: ") end)((fun(Target_N75149) -> (get({Target_N75149, '$class'})):append(Target_N75149, get({This, userName})) end)((fun(Target_N75156) -> (get({Target_N75156, '$class'})):append(Target_N75156, "Major authentication error - userName: ") end)('StringMaker':new()))))))), This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                        false -> ok
                    end,
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get(allbinary_java:static_key('GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) =:= 0) of
                        true ->
                        throw({'$return', get(allbinary_java:static_key('TagSupport', 'SKIP_BODY'))});
                        false ->
                        throw({'$return', get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE'))})
                    end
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

