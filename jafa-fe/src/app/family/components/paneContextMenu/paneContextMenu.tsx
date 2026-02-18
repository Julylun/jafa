interface PaneContextMenuProps {
    top: number,
    left: number,
    options: any[]
}

// (
//         <div
//           style={{
//             position: "absolute",
//             top: menu.y,
//             left: menu.x,
//             background: "#1e1e1e",
//             color: "white",
//             padding: "10px",
//             borderRadius: "6px",
//             boxShadow: "0 2px 10px rgba(0,0,0,0.3)"
//           }}
//         >
//           <div>➕ Add Node</div>
//           <div>📌 Paste</div>
//           <div>🗑 Delete</div>
//         </div>)

const PaneContextMenu = ({ top, left, options }: PaneContextMenuProps) => {
    return (
        <div className="bg-white absolute px-3 py-3 rounded-xl"
            style={{
                top: top,
                left: left
            }}
        >
            {options.map((value, index) => (
                <>
                    <div
                        className="text-black"
                        key={index}>{value.label}
                    </div>{(index != options.length - 1) && <div
                        className="w-full"
                        style={{ height: 0.5 }}
                    >
                        <div className="w-full h-full bg-black opacity-10"></div>
                    </div>}</>
            ))}
        </div>
    )
}

export default PaneContextMenu;