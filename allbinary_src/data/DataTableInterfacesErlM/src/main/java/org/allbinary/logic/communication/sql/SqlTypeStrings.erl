% Generated Code Do Not Modify
% package org.allbinary.logic.communication.sql
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('SqlTypeStrings').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SqlTypeStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'CHAR_COLUMN'}, "VARCHAR"),
    erlang:put({This, 'INT_COLUMN'}, "VARCHAR"),
    erlang:put({This, 'MAX_SIZE'}, "(255)"),
    erlang:put({This, 'SIXTY_SIZE'}, "(60)"),
    erlang:put({This, 'NOT_NULL'}, "NOT NULL"),
    erlang:put({This, 'ONE_SIZE'}, "(1)"),
    erlang:put({This, 'TWO_SIZE'}, "(2)"),
    erlang:put({This, 'THREE_SIZE'}, "(3)"),
    erlang:put({This, 'SIX_SIZE'}, "(6)"),
    erlang:put({This, 'ELEVEN_SIZE'}, "(11)"),
    erlang:put({This, 'TWELVE_SIZE'}, "(12)"),
    erlang:put({This, 'ONE_KB_CHAR_COLUMN'}, (fun(Target_N66188) -> (erlang:get({Target_N66188, '$class'})):toString(Target_N66188) end)((fun(Target_N66195) -> (erlang:get({Target_N66195, '$class'})):append(Target_N66195, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N66202) -> (erlang:get({Target_N66202, '$class'})):append(Target_N66202, "(1024)") end)((fun(Target_N66209) -> (erlang:get({Target_N66209, '$class'})):append(Target_N66209, erlang:get({This, 'CHAR_COLUMN'})) end)((fun(Target_N66216) -> (erlang:get({Target_N66216, '$class'})):append(Target_N66216, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new())))))),
    erlang:put({This, 'MAX_CHAR_COLUMN'}, (fun(Target_N66346) -> (erlang:get({Target_N66346, '$class'})):toString(Target_N66346) end)((fun(Target_N66353) -> (erlang:get({Target_N66353, '$class'})):append(Target_N66353, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N66360) -> (erlang:get({Target_N66360, '$class'})):append(Target_N66360, erlang:get({This, 'MAX_SIZE'})) end)((fun(Target_N66367) -> (erlang:get({Target_N66367, '$class'})):append(Target_N66367, erlang:get({This, 'CHAR_COLUMN'})) end)((fun(Target_N66374) -> (erlang:get({Target_N66374, '$class'})):append(Target_N66374, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new())))))),
    erlang:put({This, 'MAX_CHAR_COLUMN_NOT_NULL'}, (fun(Target_N66508) -> (erlang:get({Target_N66508, '$class'})):toString(Target_N66508) end)((fun(Target_N66515) -> (erlang:get({Target_N66515, '$class'})):append(Target_N66515, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N66522) -> (erlang:get({Target_N66522, '$class'})):append(Target_N66522, erlang:get({This, 'NOT_NULL'})) end)((fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):append(Target_N66529, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N66536) -> (erlang:get({Target_N66536, '$class'})):append(Target_N66536, erlang:get({This, 'MAX_SIZE'})) end)((fun(Target_N66543) -> (erlang:get({Target_N66543, '$class'})):append(Target_N66543, erlang:get({This, 'CHAR_COLUMN'})) end)((fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):append(Target_N66550, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new())))))))),
    erlang:put({This, 'SIXTY_CHAR_COLUMN_NOT_NULL'}, (fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):toString(Target_N66724) end)((fun(Target_N66731) -> (erlang:get({Target_N66731, '$class'})):append(Target_N66731, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N66738) -> (erlang:get({Target_N66738, '$class'})):append(Target_N66738, erlang:get({This, 'NOT_NULL'})) end)((fun(Target_N66745) -> (erlang:get({Target_N66745, '$class'})):append(Target_N66745, erlang:get({This, 'SIXTY_SIZE'})) end)((fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):append(Target_N66752, erlang:get({This, 'CHAR_COLUMN'})) end)((fun(Target_N66759) -> (erlang:get({Target_N66759, '$class'})):append(Target_N66759, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new()))))))),
    erlang:put({This, 'ONE_CHAR_COLUMN_NOT_NULL'}, (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):toString(Target_N66905) end)((fun(Target_N66912) -> (erlang:get({Target_N66912, '$class'})):append(Target_N66912, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N66919) -> (erlang:get({Target_N66919, '$class'})):append(Target_N66919, erlang:get({This, 'NOT_NULL'})) end)((fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):append(Target_N66926, erlang:get({This, 'ONE_SIZE'})) end)((fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):append(Target_N66933, erlang:get({This, 'CHAR_COLUMN'})) end)((fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):append(Target_N66940, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new()))))))),
    erlang:put({This, 'SIX_CHAR_COLUMN_NOT_NULL'}, (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):toString(Target_N67086) end)((fun(Target_N67093) -> (erlang:get({Target_N67093, '$class'})):append(Target_N67093, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):append(Target_N67100, erlang:get({This, 'NOT_NULL'})) end)((fun(Target_N67107) -> (erlang:get({Target_N67107, '$class'})):append(Target_N67107, erlang:get({This, 'SIX_SIZE'})) end)((fun(Target_N67114) -> (erlang:get({Target_N67114, '$class'})):append(Target_N67114, erlang:get({This, 'CHAR_COLUMN'})) end)((fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):append(Target_N67121, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new()))))))),
    erlang:put({This, 'TWELVE_CHAR_COLUMN_NOT_NULL'}, (fun(Target_N67267) -> (erlang:get({Target_N67267, '$class'})):toString(Target_N67267) end)((fun(Target_N67274) -> (erlang:get({Target_N67274, '$class'})):append(Target_N67274, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):append(Target_N67281, erlang:get({This, 'NOT_NULL'})) end)((fun(Target_N67288) -> (erlang:get({Target_N67288, '$class'})):append(Target_N67288, erlang:get({This, 'TWELVE_SIZE'})) end)((fun(Target_N67295) -> (erlang:get({Target_N67295, '$class'})):append(Target_N67295, erlang:get({This, 'CHAR_COLUMN'})) end)((fun(Target_N67302) -> (erlang:get({Target_N67302, '$class'})):append(Target_N67302, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new()))))))),
    erlang:put({This, 'TWO_INT_NOT_NULL'}, " INT(2) NOT NULL, "),
    erlang:put({This, 'THREE_INT_NOT_NULL'}, " INT(3) NOT NULL, "),
    erlang:put({This, 'FOUR_INT_NOT_NULL'}, " INT(4) NOT NULL, "),
    erlang:put({This, 'MAX_INT_NOT_NULL'}, " INT(11) NOT NULL, "),
    erlang:put({This, 'MAX_INT_UNSIGNED'}, " INT(11) UNSIGNED, "),
    erlang:put({This, 'MAX_INT_UNSIGNED_NOT_NULL'}, " INT(11) UNSIGNED NOT NULL, "),
    erlang:put({This, 'MAX_BIG_INT_NOT_NULL'}, " BIGINT(19) NOT NULL, "),
    erlang:put({This, 'MAX_BIG_INT_UNSIGNED'}, " BIGINT(19) UNSIGNED, "),
    erlang:put({This, 'MAX_BIG_INT_UNSIGNED_NOT_NULL'}, " BIGINT(19) UNSIGNED NOT NULL, "),
    erlang:put({This, 'MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL'}, " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"),
    erlang:put({This, 'LONG_BLOB'}, " LONGBLOB, "),
    erlang:put({This, 'BLOB'}, " BLOB, "),
    erlang:put({This, 'BLOB_NOT_NULL'}, " BLOB NOT NULL, "),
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
        erlang:get(allbinary_java:static_key('SqlTypeStrings', instance)).

