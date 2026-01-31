vector RED = <1.0, 0.0, 0.0>;
vector GREEN = <0.0, 1.0, 0.0>;
float timeout = 5.0;
integer current_index = 0;

// Animations
string crouching = "";
string crouchWalking = "";
string fallingDown = "";
string flying = "";
string hovering = "";
string hoveringDown = "";
string hoveringUp = "";
string jumping = "";
string landing = "";
string preJumping = "";
string running = "";
string sitting = "";
string sittingOnGround = "";
string standing = "Cow Badger Dance";
string standingUp = "";
string striding = "";
string softLanding = "";
string takingOff = "";
string turningLeft = "";
string turningRight = "";
string walking = "walk";

list AOValues = 	  ["Crouching", "CrouchWalking", "Falling Down", "Flying", "FlyingSlow", "Hovering", "Hovering Down", "Hovering Up", "Jumping", "Landing", "PreJumping", "Running", "Sitting", "Sitting on Ground", "Standing", "Standing Up", "Striding", "Soft Landing", "Taking Off", "Turning Left", "Turning Right", "Walking"];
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

default
{
    state_entry()
    {
        integer perm = llGetPermissions();
        if (perm & PERMISSION_OVERRIDE_ANIMATIONS) {
            state animating;
        }
        
        
        llRequestPermissions(llGetOwner(), PERMISSION_OVERRIDE_ANIMATIONS);
    }
    run_time_permissions(integer perm)
    {
        if (perm & PERMISSION_OVERRIDE_ANIMATIONS) {
            state animating;
        }
    }

}

state animating
{
    state_entry()
    {
        llSetColor(GREEN, ALL_SIDES);
        
        list    InventoryList;
        integer count = llGetInventoryNumber(INVENTORY_ALL);
        string  ItemName;
        while (count--)
        {
            ItemName = llGetInventoryName(INVENTORY_ALL, count);
            if (ItemName != llGetScriptName() )  
                InventoryList += ItemName; 
        }
        
        
        // llSetAnimationOverride("Standing", standing);
        // llSetAnimationOverride("Walking", walking);
		// llSetAnimationOverride("", );

		for (integer i = 0; i < llGetListLength(AOValues); ++i) {

		}
        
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
        llSetColor(RED, ALL_SIDES);
        llResetAnimationOverride("ALL"); 
    }   
    touch_start(integer num_detected)
    {
        state default;   
    }
}
