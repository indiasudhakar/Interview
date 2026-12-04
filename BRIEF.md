# Code Review Exercise

## Context

Housing officers use a button on the Case record page to send repair jobs to an external contractor's system. The button calls the Apex method `RepairJobService.sendToContractor` from a Lightning Web Component.

The same component is also planned for the tenant self-service portal (Experience Cloud).

## Your task

This code is due to go to production tomorrow, and you are the reviewer.

Talk through anything you would flag or change, and why. Think aloud. You don't need to write perfect code.

File: `force-app/main/default/classes/RepairJobService.cls`
