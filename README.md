# Salesforce Part-to-Product Sync Service

This project is a daily automated service that synchronizes custom `Part` records with standard `Product` records in Salesforce.

It runs every day at 6 AM GMT to find active `Part` records that aren't linked to a `Product`. If a matching `Product` exists, it links them; otherwise, it creates a new `Product` and then establishes the link.

### Core Features
* **Daily Automated Sync:** Runs a batch job every day at 6 AM GMT.
* **Smart Record Matching:** Finds or creates `Product` records based on `Part` name and number.
* **Permission-Based:** Can only be run by System Admins or users with the `CQ Product Admin` permission set.

### How to Run
1.  **Deploy:** Deploy the source code to a Salesforce org.
2.  **Assign Permissions:** Assign the `CQ Product Admin` permission set to your user.
3.  **Schedule Job:** Use the Developer Console to execute this one-time script:
    ```apex
    ScheduledPartProductSync.scheduleMe();
    ```

## How Do You Plan to Deploy Your Changes?

Do you want to deploy a set of changes, or create a self-contained application? Choose a [development model](https://developer.salesforce.com/tools/vscode/en/user-guide/development-models).

## Configure Your Salesforce DX Project

The `sfdx-project.json` file contains useful configuration information for your project. See [Salesforce DX Project Configuration](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_dev_ws_config.htm) in the _Salesforce DX Developer Guide_ for details about this file.

## Read All About It

- [Salesforce Extensions Documentation](https://developer.salesforce.com/tools/vscode/)
- [Salesforce CLI Setup Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_setup.meta/sfdx_setup/sfdx_setup_intro.htm)
- [Salesforce DX Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_dev_intro.htm)
- [Salesforce CLI Command Reference](https://developer.salesforce.com/docs/atlas.en-us.sfdx_cli_reference.meta/sfdx_cli_reference/cli_reference.htm)
