export default interface NodeEntity {
  id: long;
  firstName: string;
  lastName: string;
  image: string;
  alive: boolean;
  dad: NodeEntity;
  mom: NodeEntity;
  positionX: number;
  positionY: number;
}
