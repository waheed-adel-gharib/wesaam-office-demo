"use client";

import { Component, type ReactNode } from "react";

type Props = {
  children: ReactNode;
  onError: (error: Error) => void;
  fallback?: ReactNode;
};

type State = { failed: boolean };

/**
 * Catches render/WebGL errors from the 3D office scene so a broken scene shows
 * the lightweight 2D office instead of a blank page.
 */
export class SceneErrorBoundary extends Component<Props, State> {
  state: State = { failed: false };

  static getDerivedStateFromError(): State {
    return { failed: true };
  }

  componentDidCatch(error: Error) {
    console.error("[office] 3D scene failed, falling back to 2D:", error);
    this.props.onError(error);
  }

  render() {
    if (this.state.failed) return this.props.fallback ?? null;
    return this.props.children;
  }
}

export default SceneErrorBoundary;
