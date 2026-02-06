import { StorageKey } from "../../constaints/storageKey";
import { defaultTheme } from "../../constaints/defaultSettings";
import { create } from "zustand";
import { persist } from "zustand/middleware";

export const useThemeStore = create(
  persist(
    (set) => ({
      settings: { theme: defaultTheme },
      setMode: (mode) =>
        set((state) => ({
          ...state.settings,
          theme: { ...state.settings.theme, mode: mode },
        })),

      setNodeAppearance: (appearance) =>
        set((state) => ({
          ...state.settings,
          theme: { ...state.settings.theme, node_appearance: appearance },
        })),
    }),
    {
      name: "theme-store",
    },
  ),
);
