"""Reproduce the observed native list/count semantics; no native code is executed."""
import unittest

class MeasuredTimerModel:
 def __init__(self):self.timers=[];self.calls=0
 def add(self,delay,count,callback):self.timers.append({'delay':delay,'left':count,'elapsed':0,'fn':callback})
 def frame(self,delta,limit=1024):
  index=0
  # UpdateTimer re-reads Count at the bottom, including callback-appended entries.
  while index<len(self.timers):
   timer=self.timers[index]
   if timer['left']:
    timer['elapsed']+=delta
    if timer['elapsed']>=timer['delay']:
     self.calls+=1
     if self.calls>limit:raise RuntimeError('SAME_FRAME_TIMER_CHAIN')
     timer['fn']();timer['elapsed']=0;timer['left']-=1
   index+=1

class TimerRegressionTest(unittest.TestCase):
 def test_v1_recursive_25ms_chain_can_loop_same_frame(self):
  model=MeasuredTimerModel()
  def next_tick():model.add(25,1,next_tick)
  next_tick()
  with self.assertRaisesRegex(RuntimeError,'SAME_FRAME_TIMER_CHAIN'):model.frame(33)
 def test_original_one_shot_gui_does_not_reschedule(self):
  model=MeasuredTimerModel();opened=[];model.add(1200,1,lambda:opened.append(True))
  for _ in range(40):model.frame(33)
  self.assertEqual(opened,[True]);self.assertEqual(len(model.timers),1)

if __name__=='__main__':unittest.main()
