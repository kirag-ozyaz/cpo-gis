# -*- coding: utf-8 -*-
"""Prevents recursive geometry updates (point -> line -> point ...)."""


class SyncLock:
    def __init__(self):
        self.busy = False

    def __enter__(self):
        self.busy = True
        return self

    def __exit__(self, exc_type, exc, tb):
        self.busy = False
        return False
