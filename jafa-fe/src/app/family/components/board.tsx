"use client";

  // const onConnect = useCallback((params: Edge | Connection) => {
  //   setEdges((eds) => addEdge(params, eds));
  // }, []);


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
  BackgroundVariant
} from "@xyflow/react";
import { useState, useCallback, useEffect } from "react";
import "@xyflow/react/dist/style.css";
import CustomNode from "./customNode";
import { fakeNodes } from "../fakeData/nodeData";
import NodeEntity from "../../common/models/Node";
import PaneContextMenu from "./paneContextMenu/paneContextMenu";

const NodeTypes = {
  customNode: CustomNode,
};

interface menuStateInterface {
  x: number,
  y: number
}
interface BoardProps {
  nodes: NodeEntity[];
}



export default function Board({ nodes }: BoardProps) {
  const [menu, setMenu] = useState<menuStateInterface | null>(null);

  const onPaneContextMenu = (event: any) => {
    event.preventDefault();
    setMenu({
      x: event.clientX,
      y: event.clientY,
    });
  };

  useEffect(() => {
    const closeMenu = () => setMenu(null);
    window.addEventListener("click", closeMenu);
    return () => window.removeEventListener("click", closeMenu);
  }, []);

  const implementNode: Node[] = [];
  const implementEdges: Edge[] = [];
  for (var _node of nodes) {
    const pushingNode = {
      id: `${_node.id}`,
      position: {
        x: _node.positionX,
        y: _node.positionY
      },
      data: {
        label: _node.id,
        firstName: _node.firstName,
        lastName: _node.lastName,
        birthDate:  new Date(),
        gender: 1,
        isAlive: _node.alive,
        settings: {
          color: "#000000",
          size: 10
        },
      },
      type: 'customNode'
    }

    if (_node.dad)
      implementEdges.push({
        id: `edge-${_node.id}-dad`,
        source: _node.id,
        target: _node.dad.id,
        targetHandle: "dad",
        animated: true,
        type: "step"
      });

    if (_node.mom)
      implementEdges.push({
        id: `edge-${_node.id}-dad`,
        source: _node.id,
        target: _node.mom.id,
        targetHandle: "mom",
        animated: true,
        type: "step"
      });

    implementNode.push(pushingNode);
  }
  const options = [
    {label: 'Add'},
    {label: 'Edit'},
    {label: 'Delete'}
  ]
  return (
    <div className="w-full h-full bg-white">
      <ReactFlow
        nodes={implementNode}
        nodeTypes={NodeTypes}
        onContextMenu={onPaneContextMenu}
        // edges={edges}
        // onNodesChange={null}
        // onEdgesChange={}
        // onConnect={onConnect}
      >
        <Background
          variant={BackgroundVariant.Dots}
          bgColor="#F3F1EB"
        />
        <Controls />
        <MiniMap />
      </ReactFlow>

       {menu && <PaneContextMenu top={menu.y} left={menu.x} options={options}/>}
    </div>


  );
}