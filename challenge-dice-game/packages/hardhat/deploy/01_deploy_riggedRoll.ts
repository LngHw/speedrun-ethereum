import { artifacts, deployScript } from "../rocketh/deploy.js";

export default deployScript(
  async env => {
    const { deployer } = env.namedAccounts;
    const diceGame = env.get("DiceGame");

    const riggedRoll = await env.deploy("RiggedRoll", {
      account: deployer,
      artifact: artifacts.RiggedRoll,
      args: [diceGame.address],
    });

    // Wallet used in the frontend; as owner it can call withdraw()
    await env.execute(riggedRoll, {
      functionName: "transferOwnership",
      args: ["0x71Eb8599829f8be38004c02Aa4402A4dd2dE1dD5"],
      account: deployer,
    });
  },
  { tags: ["RiggedRoll"] },
);
