import java.util.logging.Logger;
import org.bukkit.*;
import org.bukkit.command.*;
import org.bukkit.entity.*;
import org.bukkit.plugin.java.*;
import org.bukkit.DyeColor;
import org.bukkit.Location;
import org.bukkit.Material;
import org.bukkit.World;
import org.bukkit.block.Block;

class MCRandomNames extends JavaPlugin {
    public static final Logger LOG = Logger.getLogger("Minecraft");

    // STEP 1
    public static DyeColor getRandomDyeColor() {
        DyeColor[] colors = {
            DyeColor.RED,
            DyeColor.BLUE,
            DyeColor.GREEN,
            DyeColor.YELLOW,
            DyeColor.PINK,
            DyeColor.PURPLE
        };

        int index = (int)(Math.random() * colors.length);
        return colors[index];
    }

    // STEP 2
    public static String getRandomName() {
        String[] names = {
            "Cooper", "Fido", "Rover", "Spot",
            "Buddy", "Max", "Charlie", "Rocky"
        };

        // pick two random names
        String first = names[(int)(Math.random() * names.length)];
        String second = names[(int)(Math.random() * names.length)];

        // first half of first name
        String firstHalf = first.substring(0, first.length() / 2);

        // second half of second name
        String secondHalf = second.substring(second.length() / 2);

        return firstHalf + secondHalf;
    }

    // STEP 3
    /*
     BETTER NAMING ALGORITHM:

     Instead of splitting names exactly in half (which can create bad results),
     we:
     1. Pick TWO random names
     2. Take a RANDOM split point in each name (not always halfway)
     3. Combine:
        - start of first name (0 → random index)
        - end of second name (random index → end)

     This creates more natural and varied names.
    */
    public static String betterNamingAlgorithm() {
        String[] names = {
            "Cooper", "Fido", "Rover", "Spot",
            "Buddy", "Max", "Charlie", "Rocky",
            "Duke", "Bear"
        };

        String a = names[(int)(Math.random() * names.length)];
        String b = names[(int)(Math.random() * names.length)];

        int splitA = (int)(Math.random() * a.length());
        int splitB = (int)(Math.random() * b.length());

        String partA = a.substring(0, splitA);
        String partB = b.substring(splitB);

        return partA + partB;
    }

    // STEP 4
    public void executePetWolfCommand(Player me) {
        Location spot = me.getLocation();
        World world = me.getWorld();

        Wolf myWolf = world.spawn(spot, Wolf.class);

        // tame wolf
        myWolf.setTamed(true);

        // set owner
        myWolf.setOwner(me);

        // random color
        DyeColor color = getRandomDyeColor();
        myWolf.setCollarColor(color);

        // random name
        String name = getRandomName();
        myWolf.setCustomName(name);
        myWolf.setCustomNameVisible(true);

        // log message
        LOG.info("Wolf named " + name + " with color " + color + " was created.");
    }

    // STEP 5
    public void executeRainbowRoadCommand(Player me) {
        Location spot = me.getLocation();
        World world = me.getWorld();

        Material[] myPattern = {
            Material.RED_WOOL,
            Material.GREEN_WOOL,
            Material.BLUE_WOOL
        };

        for (int i = 0; i < 25; i++) {
            int index = i % myPattern.length;

            Block block = world.getBlockAt(
                spot.getBlockX() + i,
                spot.getBlockY(),
                spot.getBlockZ()
            );

            block.setType(myPattern[index]);
        }
    }

    public boolean onCommand(CommandSender sender, Command command,
        String label, String[] arguments) {

        if (label.equalsIgnoreCase("petwolf")) {
            if (sender instanceof Player) {
                Player me = (Player) sender;
                executePetWolfCommand(me);
                return true;
            }
        }

        if (label.equalsIgnoreCase("rainbowroad")) {
            if (sender instanceof Player) {
                Player me = (Player) sender;
                executeRainbowRoadCommand(me);
                return true;
            }
        }

        return false;
    }
}
