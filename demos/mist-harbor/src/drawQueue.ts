import { en } from './locale.ts'
/** One outstanding frame, including when an input event asks for a redraw.
 * Poll without blocking the JS thread or spinning on a busy driver. */
export function drawQueue(gl:WebGL2RenderingContext,software=false) {
  // 仅在明确验证 SwiftShader 后延长等待。仍然只允许一帧在途。
  const timeout=software?60_000:8_000
  let pending:WebGLSync|null=null
  let submitted=0
  function submit(){
    if(gl.isContextLost())return
    pending=gl.fenceSync(gl.SYNC_GPU_COMMANDS_COMPLETE,0)
    if(!pending)throw Error((en ? 'Rendering stopped because frame progress could not be confirmed.' : '无法确认绘制进度，已停止提交画面。'))
    submitted=performance.now()
    gl.flush()
  }
  function available(){
    if(gl.isContextLost())return false
    if(!pending)return true
    const result=gl.clientWaitSync(pending,0,0)
    if(result===gl.TIMEOUT_EXPIRED){
      if(performance.now()-submitted>timeout){
        if(software)throw Error(en ? 'Software rendering took over a minute and has stopped. Check the CPU load.' : '软件渲染等待超过一分钟，已停止提交画面。请检查 CPU 负载。')
        throw Error(en ? 'Rendering timed out and has stopped. Close the page and check your graphics device.' : '绘制等待超时，已停止提交画面。请关闭页面，检查图形设备。')
      }
      return false
    }
    gl.deleteSync(pending)
    pending=null
    if(result===gl.WAIT_FAILED)throw Error((en ? 'Rendering stopped because the frame status could not be confirmed.' : '无法确认绘制状态，已停止提交画面。'))
    return true
  }
  async function drain(){
    submit()
    while(!available()){
      if(gl.isContextLost())throw Error((en ? 'The graphics connection was lost during startup. Loading stopped.' : '启动时图形连接中断，已停止加载。'))
      await new Promise(requestAnimationFrame)
    }
  }
  // Sync objects from a lost context are invalid after restoration.
  return {submit,available,drain,reset(){pending=null}}
}
