import React from "react";
import Image from "next/image";
import Divider from "./Divider";
import { useThemeStore } from "../../common/utils/stores/themeStore";
import { useState } from "react";
import { Handle, Position } from "@xyflow/react";

const formatDate = (
  date: Date,
  format: "YYYY/MM/DD" | "DD/MM/YYYY" | "MM/YYYY" | "YYYY",
) => {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");

  switch (format) {
    case "YYYY/MM/DD":
      return `${year}/${month}/${day}`;
    case "DD/MM/YYYY":
      return `${day}/${month}/${year}`;
    case "MM/YYYY":
      return `${month}/${year}`;
    case "YYYY":
      return `${year}`;
    default:
      return `${year}/${month}/${day}`;
  }
};

const formatName = (
  firstName: string,
  lastName: string,
  format: "first_last" | "last_first",
) => {
  return format === "first_last"
    ? `${firstName} ${lastName}`
    : `${lastName} ${firstName}`;
};

const CustomNode = ({
  data,
}: {
  data: {
    label: string;
    firstName: string;
    lastName: string;
    birthDate: Date;
    gender: number;
    isAlive: boolean;
  };
}) => {
  const themeMode = useThemeStore((state: any) => state.settings.theme.mode);
  const nodeAppearanceSettings = useThemeStore(
    (state: any) => state.settings.theme.node_appearance,
  );

  const [informationExpanded, setInformationExpanded] = useState(false);

  return (
    <div
      style={{
        backgroundColor: themeMode === "dark" ? "#121212" : "#FFFFFF",
        color: themeMode === "dark" ? "#FFFFFF" : "#000000",
      }}
      className="w-fit h-fit shadow-md px-8 py-4 rounded-xl flex flex-col items-center justify-center"
    >
      <Handle
        type="target"
        position={Position.Top}
        id="dad"
        style={{
          width: 10,
          height: 10,
          borderRadius: 5,
          backgroundColor: themeMode === "dark" ? "#FFFFFF" : "#000000",
        }}
      />
      <Handle
        type="target"
        position={Position.Top}
        id="mom"
        style={{
          width: 10,
          height: 10,
          borderRadius: 5,
          backgroundColor: themeMode === "dark" ? "#FFFFFF" : "#000000",
        }}
      />
      <Handle
        type="source"
        position={Position.Bottom}
        id="children"
        style={{
          width: 10,
          height: 10,
          borderRadius: 5,
          backgroundColor: themeMode === "dark" ? "#FFFFFF" : "#000000",
        }}
      />

      <Image
        className="rounded-full w-35 h-35"
        src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvAljt2CRnukkxptiKDkN_-NpT987J7FO_IGrvJ-WBm9V_0h-tw2T4PvmOlvhXdgOfqx4LS0AkZESfNG5zEk84P46YumQoKR8mUCS3ug&s=10"
        alt="Node Image"
        width={20}
        height={20}
      />

      <div className="w-full h-6 mb-2">
        <Divider />
      </div>

      <div className="flex flex-col items-center justify-center my-2">
        <p className="text-center text-black font-bold">
          {formatName(
            data.firstName,
            data.lastName,
            nodeAppearanceSettings.name_order,
          )}
        </p>
        <p className="text-center text-[#797979]">
          {formatDate(data.birthDate, nodeAppearanceSettings.birth_date_format)}
        </p>
        {data.isAlive === true && (
          <p className="text-center text-[#31A12F]">{"Alive"}</p>
        )}
        {data.isAlive === false && (
          <p className="text-center text-[#E53939]">{"Deceased"}</p>
        )}
      </div>
    </div>
  );
};

export default CustomNode;
