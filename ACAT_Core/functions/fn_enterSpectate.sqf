/*
    ACAT Core - Enter Spectate
*/

params [
    ["_trigger", objNull, [objNull]]
];

if (isNull _trigger) exitWith {
    systemChat "[ACAT Spectate] Invalid spectate trigger.";
};

private _allowedSides = [];


// ============================================================================
// Resolve spectate sides
// ============================================================================

if (missionNamespace getVariable ["ACAT_Spectate_OverrideModule", false]) then
{
    // CBA Addon Settings

    if (missionNamespace getVariable ["ACAT_Spectate_PlayerSide", true]) then {
        _allowedSides pushBackUnique (side player);
    };

    if (missionNamespace getVariable ["ACAT_Spectate_BLUFOR", false]) then {
        _allowedSides pushBackUnique west;
    };

    if (missionNamespace getVariable ["ACAT_Spectate_OPFOR", false]) then {
        _allowedSides pushBackUnique east;
    };

    if (missionNamespace getVariable ["ACAT_Spectate_GREENFOR", false]) then {
        _allowedSides pushBackUnique independent;
    };

    if (missionNamespace getVariable ["ACAT_Spectate_CIV", false]) then {
        _allowedSides pushBackUnique civilian;
    };
}
else
{
    // 3DEN Module Settings

    if (_trigger getVariable ["ACAT_spectatePlayerSide", true]) then {
        _allowedSides pushBackUnique (side player);
    };

    if (_trigger getVariable ["ACAT_spectateBLUFOR", false]) then {
        _allowedSides pushBackUnique west;
    };

    if (_trigger getVariable ["ACAT_spectateOPFOR", false]) then {
        _allowedSides pushBackUnique east;
    };

    if (_trigger getVariable ["ACAT_spectateGREENFOR", false]) then {
        _allowedSides pushBackUnique independent;
    };

    if (_trigger getVariable ["ACAT_spectateCivilian", true]) then {
        _allowedSides pushBackUnique civilian;
    };
};


// ============================================================================
// Start ACE Spectator
// ============================================================================

[true, false, true] call ace_spectator_fnc_setSpectator;


// Allow first person, third person and free camera
[[0,1,2], []] call ace_spectator_fnc_updateCameraModes;


// ============================================================================
// Configure spectator units
// ============================================================================

// Clear existing spectator units
[[], allUnits] call ace_spectator_fnc_updateUnits;


// Find units belonging to permitted sides
private _allowedUnits = allUnits select {
    (side _x) in _allowedSides
};


// Add permitted units, excluding the spectator
[_allowedUnits, [player]] call ace_spectator_fnc_updateUnits;


// ============================================================================
// Configure spectator sides
// ============================================================================

private _allSides = [
    west,
    east,
    independent,
    civilian
];

private _blockedSides = _allSides - _allowedSides;

[_allowedSides, _blockedSides] call ace_spectator_fnc_updateSides;


true