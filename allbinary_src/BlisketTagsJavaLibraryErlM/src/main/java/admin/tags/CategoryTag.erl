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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, xsl, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TableTag':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'CategoryHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'CategoryRequestHelperFactory':new()).

setXsl(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, xsl}, Value);
setXsl(This, Argument1) ->
    'TableTag':setXsl(This, Argument1).

% throws LicensingException
viewCategory(This) ->
        try
        try
            AnyType = (fun(Target_N66211) -> (erlang:get({Target_N66211, '$class'})):getInstance(Target_N66211, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('CategoryRequestHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "viewCategory", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
viewCategories(This) ->
        try
        try
            AnyType = (fun(Target_N66748) -> (erlang:get({Target_N66748, '$class'})):getInstance(Target_N66748, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('CategoryRequestHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "viewCategories", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (erlang:get({This, '$class'})):isEnabled(This) of
                true ->
                case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                    true ->
                    (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):put(Target_N67323, erlang:get({'TransformInfoData':getInstance(), 'TEMPLATEFILENAME'}), erlang:get({This, xsl})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                    case ((fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):compareTo(Target_N67388, erlang:get({'CategoryData':getInstance(), 'VIEW'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67258', output}, (erlang:get({This, '$class'})):viewCategory(This)),
                        case (fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):contains(Target_N67712, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N67771) -> (erlang:get({Target_N67771, '$class'})):print(Target_N67771, erlang:get({local, ?MODULE, 'N67258', output})) end)((fun(Target_N67778) -> (erlang:get({Target_N67778, '$class'})):getOut(Target_N67778) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end;
                        false ->
                        case ((fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):compareTo(Target_N67446, erlang:get({'CategoryData':getInstance(), 'VIEW'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67258', output}, (erlang:get({This, '$class'})):viewCategories(This)),
                        case (fun(Target_N67565) -> (erlang:get({Target_N67565, '$class'})):contains(Target_N67565, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N67624) -> (erlang:get({Target_N67624, '$class'})):print(Target_N67624, erlang:get({local, ?MODULE, 'N67258', output})) end)((fun(Target_N67631) -> (erlang:get({Target_N67631, '$class'})):getOut(Target_N67631) end)(erlang:get({This, pageContext})));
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
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

