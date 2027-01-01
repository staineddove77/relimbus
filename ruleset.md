---
title: Re::Limbus Ruleset
---

# Core Changes

## Decision Making

There is now a shared Deck where all IDs' Skills are placed. By default IDs provide a Basic Attack, a Basic Defense and two other Skills for a total of 24 Skills in the Deck from 6 IDs.

At the start of the turn, draw 7 Skills and gain 7 Starlight, which may be spent on Skills to be used. Skills can then be placed on a Dashboard.

- The Dashboard is divided into the top and bottom halves, and horizontally divided into slots, where player and enemy Skills are placed respectively.
- Enemy Skills have a target by default, but are redirected to the Skill below them on the Dashboard if the player places a Skill there.
- Player Skills placed on a slot of the Dashboard will attack the foremost enemy on the field by default if it goes unopposed.

Furthermore, once per turn, if a Sinner is being targeted by an enemy Skill, they may respond to it using their Basic Attack or Defense for its Starlight cost. This is labelled the Free Skill of the turn.

## Attack & Defense Behavior

### Unopposed Attacks 

Attacks no longer have cumulative value. Instead each Coin does its own individual hit.

Enemy Skills can have more than one target via subtargeting, which instead targets other slots on the Dashboard.

### Attacks vs Attacks

When two Attacks are on the same slot, they enter a Clash.

- Whenever two Attacks are clashing, they roll a single Coin instead of all Coins.
- Clashes are decided in a best of three. The winner of the clash attacks first with a +50% bonus, and the loser attacks with a -50% loss.

### Attacks vs Defenses 

When a Defense is slotted against an enemy Attack, be it as the main target or when part of the subtargets of a separate Attack, the Defense is used against it. A Defense can be reused against all incoming attacks against its slot.

- Blocks and Evades roll against every hit of an attack. (TODO: maybe better roles for block vs evade)
  - Blocks reduce incoming damage by its roll (as though the enemy had Power down). 
  - Evades negate hits if they roll equal or above the hit they're reacting to, and otherwise let attacks go through.
- Counters work just like in vanilla, with the exception that they're reusable

## Sanity Points

SP now ranges between -100 and 100. SP does not affect heads chance but can be spent by EGO Skills or certain unit abilities just fine. If an unit's current HP% is equal or below (-SP), they will Panic next turn (this will be shown with a blue Stagger-like bar).

SP is gained:

- On turn end (+5).
- After a clash (+10).
- Using a Defense (+5, counts reuses).
- On enemy kill (+10).
- Other special conditons specific to the ID.

SP is lost:

- On ally death (-10).

## Sin Resources, EGOs and Sin Passives

On Combat Start, for each selected Skill on the Dashboard, generate 1 Sin Resource of its Sin Affinity.

Alterations to Sin Resources and EGO Skills:

- Each Sinner carries their Base EGO as well as three other EGO Skills (there's no Risk Rank restriction unlike vanilla).
- EGO Skills do not cost Starlight to use.
- Any spent Sin Resources are not considered as such for Sin Passives until turn end.
- Sin Resource overlaps between EGOs used do not spend more resources - instead, whichever requirement is higher is the one that has to be paid (e.g. Forest of the Flames and Capote Ishmael only pay 3 Wrath instead of 5).

Some EGO Skills and Passives have an X Wildcard cost, which indicates the player needs a combination of X Sin Resources from the other mentioned Sin Resources on top of the other requirements. For example, a Passive that needs 2 Wrath 2 Lust 2 Wildcard will demand at least 2 Wrath, 2 Lust and then a combination of 2 resources from Wrath and/or Lust (e.g. 4 Wrath 2 Lust, 2 Wrath 4 Lust, 3 Wrath 3 Lust).

## Durante

Dante gains 3 uses to be spent on one of the following abilities for an encounter. They cannot use the same ability twice in an encounter:

- Pigritia: halve enemy speed for this turn. Select a number of Skills on hand to Retain until used.
- Superbia: select an EGO Skill. It does not cost SP or EGO Resources this turn. Gain 4/3/2/1 Starlight if the selected Skill is a ZAYIN/TETH/HE/WAW.
- Morostasis: for this turn, all units ignore Clash Power modifiers.
- Irae: select a Sinner. For this turn, they cannot drop below 1 HP, cannot Stagger and gain 200 [Might](/statuses.html#Might).
- Luxuria: for this turn, all units always roll heads on their Coins.

## Damage Formula

The damage formula now looks as follows:

$Damage\ =\ (Base\ Power\ +\ Base\ Damage)\ \times\ B\ \times\ D\ \times\ R\ \times\ X$

Where:

- **Base Power**, calculated from tossing a Coin for the attack.
- **Base Damage**: provided by certain effects as a modifier purely additive over Base Power.
- **B**ase Multiplier: additive over all modifiers that come from a Sinner's ID and EGOs (see stuff like EGO passives granting +% damage or the IDs themselves offering a percentile modifier).
- **D**ynamics: additive over all modifiers that are intended to apply outside of a specific kit (for example, Damage Up, Damage Down, Fragility, Protection).
- **R**esitances: the product of the target's Resistances together.
- E**X**tra: *multiplicative* over other modifiers like Resonance, damage mitigation or increment from clashing or any unique damage modifiers specific to a boss or a playable unit.

## Other Quality of Life Changes

- Resonance has been changed so that, per each Skill that participates in it past the first, all Skills that participate in it deal +3% more damage and take -1.5% less damage.
- Skills do not have Offense Level, but instead a Base Damage modifier to improve the damage of lower coined Skills.
- Clash Power Up/Down now only provides a clash difference every 3 stack difference.
- Turn 1 mulligan, may be repeated as often as desired.
- Aggro is now a regular buff instead of a Slot modifier. It makes the unit count as if it were present (Aggro) more times, adding bias towards random chance targeting.

# Teambuilding

## Support Passive

After selecting the 6 Sinners to be deployed, the next 6 Sinners selected become Supports in the same order they were selected (e.g. the first deployed Sinner has the first Support attached to them, the second deployed Sinner has the second Support, and so on). The Support then provides to said deployed ally their Support Passive.

To be determined: potentially, Support allies may be deployed once the fronting Sinner is dead.

## Lenses

Lenses are also passives that can be equipped that do not belong to any specific ID. No two deployed Sinners can carry the same Lens. The following 

- ???: on turn end, recover 10 SP if this unit did not use any Skills this turn.
- ???: on turn start, if this unit only used a Basic Skill last turn, draw one non-Basic Skill this turn.
- Polymorph: grants the Polymorph tag to this Sinner, which makes it count as though it had all possible Tags.
- TODO: make up more lowkey
