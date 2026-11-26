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
% import admin.taghelpers.StaticPagesHelperFactory
% import admin.taghelpers.StaticPagesRequestHelperFactory
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchData
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StaticPagesTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, xslFile, undefined),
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
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'StaticPagesHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'StaticPagesRequestHelperFactory':new()).

setXsl(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, xslFile}, Value);
setXsl(This, Argument1) ->
    'TableTag':setXsl(This, Argument1).

% throws LicensingException
generateStaticPages(This) ->
        try
        try
            AnyType = (fun(Target_N66216) -> (erlang:get({Target_N66216, '$class'})):getInstance(Target_N66216, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('StaticPagesRequestHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "generateStaticPages", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
makePublic(This) ->
        try
        try
            AnyType = (fun(Target_N66757) -> (erlang:get({Target_N66757, '$class'})):getInstance(Target_N66757, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('StaticPagesRequestHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "makePublic", undefined),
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
                    case ((fun(Target_N67336) -> (erlang:get({Target_N67336, '$class'})):compareTo(Target_N67336, erlang:get(allbinary_java:static_key('SearchData', 'GENERATESTATICPAGES'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        (fun(Target_N67616) -> (erlang:get({Target_N67616, '$class'})):put(Target_N67616, erlang:get({'TransformInfoData':getInstance(), 'TEMPLATEFILENAME'}), erlang:get({This, xslFile})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                        erlang:put({local, ?MODULE, 'N67267', output}, (erlang:get({This, '$class'})):generateStaticPages(This)),
                        case (fun(Target_N67722) -> (erlang:get({Target_N67722, '$class'})):contains(Target_N67722, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N67781) -> (erlang:get({Target_N67781, '$class'})):print(Target_N67781, erlang:get({local, ?MODULE, 'N67267', output})) end)((fun(Target_N67788) -> (erlang:get({Target_N67788, '$class'})):getOut(Target_N67788) end)(erlang:get({This, pageContext})));
                            false -> ok
                        end;
                        false ->
                        case ((fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):compareTo(Target_N67386, erlang:get(allbinary_java:static_key('SearchData', 'MAKEPUBLIC'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67267', output}, (erlang:get({This, '$class'})):makePublic(This)),
                        case (fun(Target_N67504) -> (erlang:get({Target_N67504, '$class'})):contains(Target_N67504, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N67563) -> (erlang:get({Target_N67563, '$class'})):print(Target_N67563, erlang:get({local, ?MODULE, 'N67267', output})) end)((fun(Target_N67570) -> (erlang:get({Target_N67570, '$class'})):getOut(Target_N67570) end)(erlang:get({This, pageContext})));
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

