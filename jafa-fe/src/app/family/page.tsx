import { ReactFlow } from "@xyflow/react";
import "@xyflow/react/dist/style.css";
import Board from "./components/board";

export default function FamilyPage() {
  return (
    <div className="w-full h-screen bg-white">
      <Board />
    </div>
  );
}
