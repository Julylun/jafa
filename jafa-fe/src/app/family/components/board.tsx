"use client";
import {
  ReactFlow,
  applyNodeChanges,
  applyEdgeChanges,
  addEdge,
  Background,
  Controls,
  MiniMap,
  Connection,
  Edge,
  Node,
} from "@xyflow/react";
import { useState, useCallback } from "react";
import "@xyflow/react/dist/style.css";
import CustomNode from "./customNode";
import { fakeNodes } from "../fakeData/nodeData";

const NodeTypes = {
  customNode: CustomNode,
};

export default function Board() {
  const [nodes, setNodes] = useState<Node[]>(fakeNodes);
  const [edges, setEdges] = useState<Edge[]>([
    {
      id: "edge-1",
      source: "3",
      target: "1",
      targetHandle: "mom",
      animated: true,
      type: "step",
    },
    {
      id: "edge-2",
      source: "2",
      target: "1",
      targetHandle: "dad",
      animated: true,
      type: "step",
    },
  ]);

  const onConnect = useCallback((params: Edge | Connection) => {
    setEdges((eds) => addEdge(params, eds));
  }, []);

  return (
    <div className="w-full h-full bg-white">
      <ReactFlow
        nodes={nodes}
        nodeTypes={NodeTypes}
        edges={edges}
        onNodesChange={applyNodeChanges}
        onEdgesChange={applyEdgeChanges}
        onConnect={onConnect}
      >
        <Background />
        <Controls />
        <MiniMap />
      </ReactFlow>
    </div>
  );
}
