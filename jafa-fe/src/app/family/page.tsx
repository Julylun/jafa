import { ReactFlow } from "@xyflow/react";
import "@xyflow/react/dist/style.css";
import Board from "./components/board";
import { getAllNodes } from "../api/node.api";

export default function FamilyPage() {
  const nodes = getAllNodes();
  return (
    <div className="w-full h-screen bg-white">
      <Board />
    </div>
  );
}
