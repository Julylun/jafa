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

export default function Board() {
  const [nodes, setNodes] = useState<Node[]>([
    { id: "1", position: { x: 50, y: 50 }, data: { label: "Node 1" } },
    { id: "2", position: { x: 250, y: 50 }, data: { label: "Node 2" } },
  ]);

  const [edges, setEdges] = useState<Edge[]>([]);

  const onConnect = useCallback((params: Edge | Connection) => {
    setEdges((eds) => addEdge(params, eds));
  }, []);

  return (
    <div className="w-full h-full bg-white">
      <ReactFlow
        nodes={nodes}
        // nodeTypes={{ custom: CustomNode }}
        edges={edges}
        onNodesChange={applyNodeChanges}
        onEdgesChange={applyEdgeChanges}
        onConnect={addEdge}
      >
        <Background />
        <Controls />
        <MiniMap />
      </ReactFlow>
    </div>
  );
}
