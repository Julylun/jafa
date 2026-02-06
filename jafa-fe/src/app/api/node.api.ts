import Config from "../common/utils/configs";

const API_URL = Config.API_URL;

const getAllNodes = async () => {
  const response = await fetch(`${API_URL}/api/node`, {
    method: "GET",
    headers: {
      "Content-Type": "application/json",
    },
  });
  return response.json();
};

export { getAllNodes };
