# -*- coding: utf-8 -*-

def get_content():
    import plan_03_base
    return plan_03_base.get_content()

if __name__ == '__main__':
    import plan_03
    print("Plan 03 lines:", len(plan_03.get_content().splitlines()))
