from apscheduler.schedulers.blocking import BlockingScheduler
import datetime

def task_one():
    print("Task One executed at", datetime.datetime.now())

def task_two():
    print("Task Two executed at", datetime.datetime.now())

scheduler = BlockingScheduler()
scheduler.add_job(task_one, 'cron', hour=5)
scheduler.add_job(task_two, 'cron', hour=16)

if __name__ == '__main__':
    try:
        print("Task manager started. Press Ctrl+C to exit.")
        scheduler.start()
    except KeyboardInterrupt:
        print("Task manager terminated.")
