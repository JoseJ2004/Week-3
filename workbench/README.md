# MySQL Workbench model

The SQL scripts are the authoritative schema. A native `project_model.mwb` file is not included because MySQL Workbench is not available in the package-building environment.

To create it on your computer:

1. Run `scripts/setup.sh` on a fresh MySQL server.
2. Connect MySQL Workbench to that server.
3. Choose **Database → Reverse Engineer**, select `equipment_checkout`, and complete the wizard.
4. Open the EER diagram, arrange the five tables, and check the four foreign-key relationships.
5. Save the model as `workbench/project_model.mwb` using **File → Save Model As**.
6. Commit the model after checking that it contains no connection credentials.

The conceptual and logical ERDs are already provided in `docs/` as PNG files.
