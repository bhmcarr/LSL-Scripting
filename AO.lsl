vector RED = <1.0, 0.0, 0.0>;
vector GREEN = <0.0, 1.0, 0.0>;
float timeout = 30.0;
integer currentIndex = 0;

// DON'T CHANGE THESE! :(
list AOValues = ["Crouching", "CrouchWalking", "Falling Down", "Flying", "FlyingSlow", "Hovering", "Hovering Down", "Hovering Up", "Jumping", "Landing", "PreJumping", "Running", "Sitting", "Sitting on Ground", "Standing", "Standing Up", "Striding", "Soft Landing", "Taking Off", "Turning Left", "Turning Right", "Walking"];

// CHANGE THESE! :)
list animationNames = [
    "", // Crouching
    "", // CrouchWalking
    "", // Falling Down
    "", // Flying
    "", // FlyingSlow
    "", // Hovering
    "", // Hovering Down
    "", // Hovering Up
    "", // Jumping
    "", // Landing
    "", // PreJumping
    "", // Running
    "", // Sitting
    "", // Sitting on Ground
    "", // Standing
    "", // Standing Up
    "", // Striding
    "", // Soft Landing
    "", // Taking Off
    "", // Turning Left
    "", // Turning Right
    ""  // Walking
];

// CHANGE THESE TOO!! :)
list standingAnimationNames = ["", ""];

default
{
    state_entry()
    {
        // llOwnerSay("Initializing..");
        llRequestPermissions(llGetOwner(), PERMISSION_OVERRIDE_ANIMATIONS);
    }

    run_time_permissions(integer perm)
    {
        if (perm & PERMISSION_OVERRIDE_ANIMATIONS) {
            // llOwnerSay("Initialization complete!");
            state animating;
        }
    }

}

state animating
{
    state_entry()
    {
        llOwnerSay("AO is ON!");
        llSetColor(GREEN, ALL_SIDES);
        llSetTimerEvent(timeout);

        integer i;
        for (i = 0; i < llGetListLength(AOValues); ++i) {
            if (llList2String(animationNames, i) != "") {
                llSetAnimationOverride(llList2String(AOValues, i), llList2String(animationNames, i));
                llSetAnimationOverride("Standing", llList2String(standingAnimationNames, 0)); // first standing animation
            }
        }
        
    }
    timer()
    {
        ++currentIndex;
        if (currentIndex >= llGetListLength(standingAnimationNames)) {
            // reset index
            currentIndex = 0;
        }
        llSetAnimationOverride("Standing", llList2String(standingAnimationNames, currentIndex));
    }

    touch_start(integer num_detected)
    {
        state paused;   
    }
    
}

state paused
{
    state_entry()
    {
        llOwnerSay("AO is OFF!");
        llSetColor(RED, ALL_SIDES);
        llResetAnimationOverride("ALL");
        llSetTimerEvent(0.0); // stop the timer
    }   
    touch_start(integer num_detected)
    {
        state default;   
    }
}
