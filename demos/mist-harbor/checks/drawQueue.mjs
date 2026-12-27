import assert from 'node:assert/strict'
import {mock} from 'node:test'
import {drawQueue} from '../src/drawQueue.ts'

// 用虚拟时钟覆盖慢首帧、驱动拒绝和上下文丢失，测试不创建图形设备。
let now=0
const clock=mock.method(performance,'now',()=>now)
try{
  for(const software of [false,true]){
    let lost=false,deleted=0,flushed=0
    const gl={
      SYNC_GPU_COMMANDS_COMPLETE:1,TIMEOUT_EXPIRED:2,WAIT_FAILED:3,ALREADY_SIGNALED:4,
      isContextLost:()=>lost,
      fenceSync:()=>({}),
      flush(){flushed++},
      clientWaitSync(sync,flags,wait){
        assert.ok(sync)
        assert.equal(flags,0)
        assert.equal(wait,0)
        return status
      },
      deleteSync(){deleted++},
    }
    const queue=software?drawQueue(gl,true):drawQueue(gl)
    let status=gl.TIMEOUT_EXPIRED
    const timeout=software?60000:8000
    now=0
    queue.submit()
    for(now=1000;now<=timeout;now+=1000)assert.equal(queue.available(),false)
    assert.equal(flushed,1)
    assert.equal(deleted,0)
    status=gl.ALREADY_SIGNALED
    assert.equal(queue.available(),true)
    assert.equal(deleted,1)

    status=gl.TIMEOUT_EXPIRED
    queue.submit()
    now+=timeout+1
    assert.throws(queue.available,software?/软件渲染等待/:/绘制等待超时/)
    lost=true
    assert.equal(queue.available(),false)
    queue.reset()
    lost=false
    assert.equal(queue.available(),true)
    status=gl.WAIT_FAILED
    queue.submit()
    assert.throws(queue.available,/无法确认绘制状态/)
    assert.equal(deleted,2)
  }
}finally{clock.mock.restore()}
console.log('绘制等待检查通过，常规页面 8 秒，CPU 模式 60 秒，单帧异步轮询。')
