// Graphics.Canvas.getContext2D passes through a null context.
export const getContext2D = (canvas) => () => {
  const context = canvas.getContext('2d');
  if (context === null) {
    throw new Error('Failed to get a 2D canvas context.');
  }
  return context;
};
