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
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.JspTagException
% import admin.taghelpers.TagHelperFactoryInterface
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.SqlStrings
% import org.allbinary.logic.java.bool.BooleanUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.PropertiesTag
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TableTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PropertiesTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PropertiesTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, enabled, undefined),
    allbinary_java:init_field(This, tagHelperFactoryInterface, undefined),
    allbinary_java:init_field(This, tagRequestHelperFactoryInterface, undefined),
    allbinary_java:init_field(This, requestObject, undefined),
    allbinary_java:init_field(This, current, undefined),
    allbinary_java:init_field(This, total, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'PropertiesTag':'$init'(This),
    init_fields(This),
        case (fun(Target_N66299) -> (erlang:get({Target_N66299, '$class'})):contains(Target_N66299, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66358) -> (erlang:get({Target_N66358, '$class'})):putF(Target_N66358, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

setIsSelected(This, Enabled) when (is_list(Enabled) orelse Enabled =:= undefined) ->
        erlang:put({This, enabled}, Enabled);
setIsSelected(This, Argument1) ->
    'PropertiesTag':setIsSelected(This, Argument1).

% throws Exception
isEnabled(This) ->
        try
        case (not (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):isEmpty(Target_N66527, erlang:get({This, enabled})) end)('StringValidationUtil':getInstance())) of
            true ->
            case ((fun(Target_N66578) -> (erlang:get({Target_N66578, '$class'})):getFromString(Target_N66578, erlang:get({This, enabled})) end)('BooleanUtil':getInstance()) orelse ((fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):compareTo(Target_N66620, "on") end)(erlang:get({This, enabled})) =:= 0)) of
                true ->
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setTagHelperFactory(This, TagHelperFactoryInterface) ->
        erlang:put({This, tagHelperFactoryInterface}, TagHelperFactoryInterface).

getTagHelperFactoryInterface(This) ->
        erlang:get({This, tagHelperFactoryInterface}).

setTagRequestHelperFactory(This, TagHelperFactoryInterface) ->
        erlang:put({This, tagRequestHelperFactoryInterface}, TagHelperFactoryInterface).

getTagRequestHelperFactoryInterface(This) ->
        erlang:get({This, tagRequestHelperFactoryInterface}).

setCurrent(This, Current) ->
        erlang:put({This, current}, Current).

getCurrent(This) ->
        erlang:get({This, current}).

setTotal(This, Total) ->
        erlang:put({This, total}, Total).

getTotal(This) ->
        erlang:get({This, total}).

% throws LicensingException
drop(This) ->
        try
        try
            AnyType = (fun(Target_N67218) -> (erlang:get({Target_N67218, '$class'})):getInstance(Target_N67218, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagHelperFactoryInterface(This)),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "drop", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop table",
            case (fun(Target_N67498) -> (erlang:get({Target_N67498, '$class'})):contains(Target_N67498, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):put(Target_N67557, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
create(This) ->
        try
        try
            AnyType = (fun(Target_N67733) -> (erlang:get({Target_N67733, '$class'})):getInstance(Target_N67733, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagHelperFactoryInterface(This)),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "create", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create table",
            case (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):contains(Target_N68013, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68072) -> (erlang:get({Target_N68072, '$class'})):put(Target_N68072, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
restore(This) ->
        try
        try
            AnyType = (fun(Target_N68233) -> (erlang:get({Target_N68233, '$class'})):getInstance(Target_N68233, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagHelperFactoryInterface(This)),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "restore", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N68513) -> (erlang:get({Target_N68513, '$class'})):contains(Target_N68513, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68572) -> (erlang:get({Target_N68572, '$class'})):put(Target_N68572, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
backup(This) ->
        try
        try
            AnyType = (fun(Target_N68733) -> (erlang:get({Target_N68733, '$class'})):getInstance(Target_N68733, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagHelperFactoryInterface(This)),
            AddressHelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "backup", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N69013) -> (erlang:get({Target_N69013, '$class'})):contains(Target_N69013, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69072) -> (erlang:get({Target_N69072, '$class'})):put(Target_N69072, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
insert(This) ->
        try
        try
            HelperClass = erlang:get({erlang:get({This, requestObject}), '$class'}),
            Method = 'Class':getMethod(HelperClass, "insert", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, requestObject}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to insert",
            case (fun(Target_N69444) -> (erlang:get({Target_N69444, '$class'})):contains(Target_N69444, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69503) -> (erlang:get({Target_N69503, '$class'})):put(Target_N69503, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
delete(This) ->
        try
        try
            HelperClass = erlang:get({erlang:get({This, requestObject}), '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), delete}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, requestObject}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N69887) -> (erlang:get({Target_N69887, '$class'})):contains(Target_N69887, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69946) -> (erlang:get({Target_N69946, '$class'})):put(Target_N69946, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
update(This) ->
        try
        try
            HelperClass = erlang:get({erlang:get({This, requestObject}), '$class'}),
            Method = 'Class':getMethod(HelperClass, "update", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, requestObject}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update",
            case (fun(Target_N70318) -> (erlang:get({Target_N70318, '$class'})):contains(Target_N70318, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70377) -> (erlang:get({Target_N70377, '$class'})):put(Target_N70377, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N70527) -> (erlang:get({Target_N70527, '$class'})):contains(Target_N70527, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                Request = (fun(Target_N70597) -> (erlang:get({Target_N70597, '$class'})):getRequest(Target_N70597) end)(erlang:get({This, pageContext})),
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TableTag Helper: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({(erlang:get({This, '$class'})):getTagHelperFactoryInterface(This), '$class'}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Request URI: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Request, '$class'})):getRequestURI(Request)),
                (fun(Target_N70826) -> (erlang:get({Target_N70826, '$class'})):putF(Target_N70826, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case ((erlang:get({This, '$class'})):getTagRequestHelperFactoryInterface(This) =/= undefined) of
                true ->
                case (fun(Target_N71041) -> (erlang:get({Target_N71041, '$class'})):contains(Target_N71041, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N71100) -> (erlang:get({Target_N71100, '$class'})):putF(Target_N71100, allbinary_java:string_concat(["TableTag RequestHelper: ", 'Class':getName(erlang:get({(erlang:get({This, '$class'})):getTagRequestHelperFactoryInterface(This), '$class'}))]), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false ->
                case (fun(Target_N70920) -> (erlang:get({Target_N70920, '$class'})):contains(Target_N70920, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70979) -> (erlang:get({Target_N70979, '$class'})):putF(Target_N70979, "TableTag RequestHelper: null", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            case (fun(Target_N71190) -> (erlang:get({Target_N71190, '$class'})):contains(Target_N71190, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71249) -> (erlang:get({Target_N71249, '$class'})):putF(Target_N71249, allbinary_java:string_concat(["TableTag this.getCommand(): ", (erlang:get({This, '$class'})):getCommand(This)]), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (erlang:get({This, '$class'})):isEnabled(This) of
                true ->
                case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                    true ->
                    case ((((((fun(Target_N71383) -> (erlang:get({Target_N71383, '$class'})):compareTo(Target_N71383, erlang:get({erlang:get({This, commonStrings}), 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N71433) -> (erlang:get({Target_N71433, '$class'})):compareTo(Target_N71433, erlang:get({'SqlStrings':getInstance(), 'INSERT_INTO'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N71489) -> (erlang:get({Target_N71489, '$class'})):compareTo(Target_N71489, erlang:get({erlang:get({This, commonStrings}), 'DELETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N71537) -> (erlang:get({Target_N71537, '$class'})):compareTo(Target_N71537, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N71585) -> (erlang:get({Target_N71585, '$class'})):compareTo(Target_N71585, erlang:get({'SqlStrings':getInstance(), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) of
                        true ->
                        erlang:put({This, requestObject}, (fun(Target_N71660) -> (erlang:get({Target_N71660, '$class'})):getInstance(Target_N71660, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)((erlang:get({This, '$class'})):getTagRequestHelperFactoryInterface(This)));
                        false -> ok
                    end,
                    case (((fun(Target_N71721) -> (erlang:get({Target_N71721, '$class'})):compareTo(Target_N71721, erlang:get({erlang:get({This, commonStrings}), 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N71771) -> (erlang:get({Target_N71771, '$class'})):compareTo(Target_N71771, erlang:get({'SqlStrings':getInstance(), 'INSERT_INTO'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) of
                        true ->
                        (erlang:get({This, '$class'})):insert(This);
                        false ->
                        case ((fun(Target_N71830) -> (erlang:get({Target_N71830, '$class'})):compareTo(Target_N71830, erlang:get({erlang:get({This, commonStrings}), 'DELETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (erlang:get({This, '$class'})):delete(This);
                        false ->
                        case (((fun(Target_N71884) -> (erlang:get({Target_N71884, '$class'})):compareTo(Target_N71884, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N71931) -> (erlang:get({Target_N71931, '$class'})):compareTo(Target_N71931, erlang:get({'SqlStrings':getInstance(), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) of
                        true ->
                        (erlang:get({This, '$class'})):update(This);
                        false -> ok
                    end
                    end
                    end,
                    case ((fun(Target_N72059) -> (erlang:get({Target_N72059, '$class'})):compareTo(Target_N72059, erlang:get(allbinary_java:static_key('GLOBALS2', 'BACKUP'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N70508', output}, (erlang:get({This, '$class'})):backup(This)),
                        case (fun(Target_N73520) -> (erlang:get({Target_N73520, '$class'})):contains(Target_N73520, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N73579) -> (erlang:get({Target_N73579, '$class'})):print(Target_N73579, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N70508', output}), "<br />"])) end)((fun(Target_N73586) -> (erlang:get({Target_N73586, '$class'})):getOut(Target_N73586) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end,
                        throw({'$return', erlang:get(allbinary_java:static_key('PropertiesTag', 'SKIP_BODY'))});
                        false ->
                        case ((fun(Target_N72109) -> (erlang:get({Target_N72109, '$class'})):compareTo(Target_N72109, erlang:get(allbinary_java:static_key('GLOBALS2', 'RESTORE'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (fun(Target_N73229) -> (erlang:get({Target_N73229, '$class'})):put(Target_N73229, "current", (erlang:get({This, '$class'})):getCurrent(This)) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                        (fun(Target_N73270) -> (erlang:get({Target_N73270, '$class'})):put(Target_N73270, "total", (erlang:get({This, '$class'})):getTotal(This)) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                        erlang:put({local, ?MODULE, 'N70508', output}, (erlang:get({This, '$class'})):restore(This)),
                        case (fun(Target_N73349) -> (erlang:get({Target_N73349, '$class'})):contains(Target_N73349, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N73408) -> (erlang:get({Target_N73408, '$class'})):print(Target_N73408, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N70508', output}), "<br />"])) end)((fun(Target_N73415) -> (erlang:get({Target_N73415, '$class'})):getOut(Target_N73415) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end,
                        throw({'$return', erlang:get(allbinary_java:static_key('PropertiesTag', 'SKIP_BODY'))});
                        false ->
                        case ((fun(Target_N72159) -> (erlang:get({Target_N72159, '$class'})):compareTo(Target_N72159, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N70508', output}, (erlang:get({This, '$class'})):drop(This)),
                        case (fun(Target_N73096) -> (erlang:get({Target_N73096, '$class'})):contains(Target_N73096, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N73155) -> (erlang:get({Target_N73155, '$class'})):print(Target_N73155, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N70508', output}), "<br />"])) end)((fun(Target_N73162) -> (erlang:get({Target_N73162, '$class'})):getOut(Target_N73162) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end,
                        throw({'$return', erlang:get(allbinary_java:static_key('PropertiesTag', 'SKIP_BODY'))});
                        false ->
                        case ((fun(Target_N72209) -> (erlang:get({Target_N72209, '$class'})):compareTo(Target_N72209, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N70508', output}, (erlang:get({This, '$class'})):create(This)),
                        case (fun(Target_N72925) -> (erlang:get({Target_N72925, '$class'})):contains(Target_N72925, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N72984) -> (erlang:get({Target_N72984, '$class'})):print(Target_N72984, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N70508', output}), "<br />"])) end)((fun(Target_N72991) -> (erlang:get({Target_N72991, '$class'})):getOut(Target_N72991) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end,
                        throw({'$return', erlang:get(allbinary_java:static_key('PropertiesTag', 'SKIP_BODY'))});
                        false ->
                        case ((fun(Target_N72259) -> (erlang:get({Target_N72259, '$class'})):compareTo(Target_N72259, erlang:get({erlang:get({This, commonStrings}), 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N70508', output}, (erlang:get({This, '$class'})):insert(This)),
                        case (fun(Target_N72766) -> (erlang:get({Target_N72766, '$class'})):contains(Target_N72766, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N72825) -> (erlang:get({Target_N72825, '$class'})):print(Target_N72825, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N70508', output}), "<br />"])) end)((fun(Target_N72832) -> (erlang:get({Target_N72832, '$class'})):getOut(Target_N72832) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end;
                        false ->
                        case ((fun(Target_N72309) -> (erlang:get({Target_N72309, '$class'})):compareTo(Target_N72309, erlang:get({erlang:get({This, commonStrings}), 'DELETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N70508', output}, (erlang:get({This, '$class'})):delete(This)),
                        case (fun(Target_N72607) -> (erlang:get({Target_N72607, '$class'})):contains(Target_N72607, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N72666) -> (erlang:get({Target_N72666, '$class'})):print(Target_N72666, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N70508', output}), "<br />"])) end)((fun(Target_N72673) -> (erlang:get({Target_N72673, '$class'})):getOut(Target_N72673) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end;
                        false ->
                        case ((fun(Target_N72359) -> (erlang:get({Target_N72359, '$class'})):compareTo(Target_N72359, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N70508', output}, (erlang:get({This, '$class'})):update(This)),
                        case (fun(Target_N72448) -> (erlang:get({Target_N72448, '$class'})):contains(Target_N72448, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N72507) -> (erlang:get({Target_N72507, '$class'})):print(Target_N72507, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N70508', output}), "<br />"])) end)((fun(Target_N72514) -> (erlang:get({Target_N72514, '$class'})):getOut(Target_N72514) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end;
                        false -> ok
                    end
                    end
                    end
                    end
                    end
                    end
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('PropertiesTag', 'EVAL_BODY_INCLUDE'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('PropertiesTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

