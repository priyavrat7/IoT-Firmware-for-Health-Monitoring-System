Contributing

Small notes to help contributors get started building firmware:

1. Gecko SDK
   - This project was developed with Gecko SDK 4.3.2. Do not include the SDK in changes — either add it as a submodule or instruct users to download it from Silicon Labs.

2. Tooling
   - Use Simplicity Studio or the GNU ARM toolchain used in the original project.

3. What to edit
   - Edit application logic in `app.c`, `main.c` and the `autogen/gatt_db.c` only when regenerating GATT DB from the .slcp project.

4. Reporting issues
   - Open GitHub issues in the repository describing platform, board, and exact error logs.


