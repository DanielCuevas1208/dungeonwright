class_name EnemyAttackPattern
extends RefCounted
## A deterministic attack cycle with windup, attack, and recovery phases.
##
## Melee and ranged patterns share the same state machine. The actor owns
## damage and projectile decisions, so leaving range or line of sight can
## cancel the hit at the attack boundary.

enum Phase { READY, WINDUP, ATTACK, RECOVERY }

const MELEE_SLAM := &"melee_slam"
const RANGED_BOLT := &"ranged_bolt"

const MELEE_WINDUP_DURATION := 0.45
const MELEE_ATTACK_DURATION := 0.12
const MELEE_RECOVERY_DURATION := 0.28

const RANGED_WINDUP_DURATION := 0.55
const RANGED_ATTACK_DURATION := 0.08
const RANGED_RECOVERY_DURATION := 0.35

## Legacy aliases for the Bonewalker melee profile.
const WINDUP_DURATION := MELEE_WINDUP_DURATION
const ATTACK_DURATION := MELEE_ATTACK_DURATION
const RECOVERY_DURATION := MELEE_RECOVERY_DURATION

var pattern_id: StringName = MELEE_SLAM
var phase: Phase = Phase.READY
var time_remaining := 0.0
var windup_duration := MELEE_WINDUP_DURATION
var attack_duration := MELEE_ATTACK_DURATION
var recovery_duration := MELEE_RECOVERY_DURATION


static func create(p_pattern_id: StringName) -> EnemyAttackPattern:
	var pattern := EnemyAttackPattern.new()
	pattern.pattern_id = p_pattern_id
	match p_pattern_id:
		RANGED_BOLT:
			pattern.windup_duration = RANGED_WINDUP_DURATION
			pattern.attack_duration = RANGED_ATTACK_DURATION
			pattern.recovery_duration = RANGED_RECOVERY_DURATION
		_:
			pattern.pattern_id = MELEE_SLAM
			pattern.windup_duration = MELEE_WINDUP_DURATION
			pattern.attack_duration = MELEE_ATTACK_DURATION
			pattern.recovery_duration = MELEE_RECOVERY_DURATION
	return pattern


## Starts a new cycle when the previous cycle is ready.
func start() -> bool:
	if phase != Phase.READY:
		return false
	phase = Phase.WINDUP
	time_remaining = windup_duration
	return true


## Advances the cycle and returns every phase entered during this step.
func advance(p_delta: float) -> Array[int]:
	var entered: Array[int] = []
	var remaining_delta := maxf(0.0, p_delta)
	while remaining_delta > 0.0 and phase != Phase.READY:
		var consumed := minf(remaining_delta, time_remaining)
		time_remaining -= consumed
		remaining_delta -= consumed
		if time_remaining > 0.000001:
			continue
		match phase:
			Phase.WINDUP:
				phase = Phase.ATTACK
				time_remaining = attack_duration
				entered.append(Phase.ATTACK)
			Phase.ATTACK:
				phase = Phase.RECOVERY
				time_remaining = recovery_duration
				entered.append(Phase.RECOVERY)
			Phase.RECOVERY:
				phase = Phase.READY
				time_remaining = 0.0
				entered.append(Phase.READY)
	return entered


## True while the attack has started but has not recovered.
func is_active() -> bool:
	return phase != Phase.READY


## Returns the progress of the current phase from zero to one.
func progress() -> float:
	match phase:
		Phase.WINDUP:
			return 1.0 - time_remaining / windup_duration
		Phase.ATTACK:
			return 1.0
		Phase.RECOVERY:
			return 1.0 - time_remaining / recovery_duration
	return 0.0