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
% import javax.servlet.jsp.JspTagException
% import admin.taghelpers.CategoryHelperFactory
% import admin.taghelpers.CategoryRequestHelperFactory
% import org.allbinary.business.category.CategoryData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, xsl, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TableTag':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):setTagHelperFactory(This, 'CategoryHelperFactory':new()),
        (get({This, '$class'})):setTagRequestHelperFactory(This, 'CategoryRequestHelperFactory':new()).

setXsl(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, xsl}, Value);
setXsl(This, Argument1) ->
    'TableTag':setXsl(This, Argument1).

% throws LicensingException
viewCategory(This) ->
        try
        try
            AnyType = (fun(Target_N66211) -> (get({Target_N66211, '$class'})):getInstance(Target_N66211, (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})) end)('CategoryRequestHelperFactory':new()),
            HelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "viewCategory", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
viewCategories(This) ->
        try
        try
            AnyType = (fun(Target_N66748) -> (get({Target_N66748, '$class'})):getInstance(Target_N66748, (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})) end)('CategoryRequestHelperFactory':new()),
            HelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "viewCategories", undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (get({This, '$class'})):isEnabled(This) of
                true ->
                case ((get({This, '$class'})):getCommand(This) =/= undefined) of
                    true ->
                    (fun(Target_N67323) -> (get({Target_N67323, '$class'})):put(Target_N67323, get({'TransformInfoData':getInstance(), 'TEMPLATEFILENAME'}), get({This, xsl})) end)((get({This, '$class'})):getPropertiesHashMap(This)),
                    case ((fun(Target_N67388) -> (get({Target_N67388, '$class'})):compareTo(Target_N67388, get({'CategoryData':getInstance(), 'VIEW'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        put({local, output}, (get({This, '$class'})):viewCategory(This)),
                        case (fun(Target_N67712) -> (get({Target_N67712, '$class'})):contains(Target_N67712, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N67771) -> (get({Target_N67771, '$class'})):print(Target_N67771, get({local, output})) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                            false -> ok
                        end;
                        false ->
                        case ((fun(Target_N67446) -> (get({Target_N67446, '$class'})):compareTo(Target_N67446, get({'CategoryData':getInstance(), 'VIEW'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        put({local, output}, (get({This, '$class'})):viewCategories(This)),
                        case (fun(Target_N67565) -> (get({Target_N67565, '$class'})):contains(Target_N67565, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N67624) -> (get({Target_N67624, '$class'})):print(Target_N67624, get({local, output})) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                            false -> ok
                        end;
                        false ->
                        throw({'$return', 'TableTag':doStartTag(This)})
                    end
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

