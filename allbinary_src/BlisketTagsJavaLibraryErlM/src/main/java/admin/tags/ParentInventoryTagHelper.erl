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
% import javax.servlet.jsp.tagext.Tag
% import org.allbinary.logic.string.StringMaker
% import tags.HelperTag

-module('ParentInventoryTagHelper').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ParentInventoryTagHelper':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ParentInventoryTagHelper', instance)).

% throws Exception
isValid(This, TagClass, ParentTag) ->
        case (ParentTag =:= undefined) of
            true ->
            erlang:error({'Exception', "Must have parent tag."});
            false ->
            case (not allbinary_java:instance_of(ParentTag, 'HelperTag')) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Must have at least a "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "tags.HelperTag"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " as parent"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "and not: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({ParentTag, '$class'}))),
            erlang:error({'Exception', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false -> ok
        end
        end.

