import { ReactFlow } from "@xyflow/react";
import "@xyflow/react/dist/style.css";
import Board from "./components/board";
import { getAllNodes } from "../api/node.api";
import NodeEntity from "../common/models/Node";

export default async function FamilyPage() {
  const nodes: NodeEntity[] = (await getAllNodes()).result;
  console.log(nodes);
  return (
    <div className="w-full h-screen bg-white">
      <Board nodes={nodes} />
    </div>
  );
}
