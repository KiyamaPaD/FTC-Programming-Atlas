export function cameraStorageKey(projectId, userId, teamId, departmentId) {
  return ['ftc_atlas_camera_v2', projectId, userId || 'guest', teamId ?? 'global', departmentId ?? 'all'].join(':')
}

export function captureAtlasCamera(view, width, height) {
  return {
    x: (width / 2 - view.x) / view.scale,
    y: (height / 2 - view.y) / view.scale,
    scale: view.scale
  }
}

export function restoreAtlasCamera(camera, width, height) {
  if (![camera?.x, camera?.y, camera?.scale].every(Number.isFinite) ||
      camera.scale < 0.45 || camera.scale > 1.8) return null

  return {
    x: width / 2 - camera.x * camera.scale,
    y: height / 2 - camera.y * camera.scale,
    scale: camera.scale
  }
}

export function matchesReaderEntry(state, node, owner) {
  if (state?.nodeId !== Number(node.id)) return false
  if (!node.isTeamNode) return state.atlasRoute === 'node'
  return state.atlasRoute === 'team-node' && state.teamId === Number(node.teamId) &&
    (state.readerOwner === owner || state.readerOwner == null)
}

export function readerScrollPosition(state) {
  const offset = state?.readerScrollTop ?? state?.connectionScrollTop
  return Number.isFinite(offset) && offset >= 0 ? offset : 0
}
