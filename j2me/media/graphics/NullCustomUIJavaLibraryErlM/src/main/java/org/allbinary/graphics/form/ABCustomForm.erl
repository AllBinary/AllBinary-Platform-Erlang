% Generated Code Do Not Modify
% package org.allbinary.graphics.form
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('ABCustomForm').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomScreen']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomScreen', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new(Title, Items, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Items, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, Items, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined) ->
    'CustomScreen':'$init'(This),
    init_fields(This),
        ok.

getAllitems(This) ->
        array:new(0, {default, undefined}).

size(This) ->
        0.

setSelectedIndex(This, Index) when is_integer(Index) ->
        ok;
setSelectedIndex(This, Argument1) ->
    'CustomScreen':setSelectedIndex(This, Argument1).

getSelectedIndex(This) ->
        0.

deleteAll(This) ->
        ok.

delete(This, ItemNum) when is_integer(ItemNum) ->
        ok;
delete(This, Argument1) ->
    'CustomScreen':delete(This, Argument1).

append(This, Item) ->
        (-1).

insert(This, ItemNum, Item) when is_integer(ItemNum) ->
        ok;
insert(This, Argument1, Argument2) ->
    'CustomScreen':insert(This, Argument1, Argument2).

set(This, ItemNum, Item) when is_integer(ItemNum) ->
        ok;
set(This, Argument1, Argument2) ->
    'CustomScreen':set(This, Argument1, Argument2).

get(This, ItemNum) when is_integer(ItemNum) ->
        'ABCustomItem':getNullInstance();
get(This, Argument1) ->
    'CustomScreen':get(This, Argument1).

getWidth(This) ->
        erlang:error({'RuntimeException'}).

paint(This, Graphics) ->
        ok.

getTitle(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

