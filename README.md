# CSharp-Code-Snippets

Reusable C# and XML code snippets for Visual Studio (with one-click installer).

## Available Snippets

| Shortcut | File | Where to Use | Description |
| :--- | :--- | :--- | :--- |
| `empclass` | `EmpClass.snippet` | `.cs` files | Creates an `Emp` class with `Id`, `Name`, `Address`, and `EmpDetails()` |
| `sot` | `EmpClass.snippet` | `.snippet` (XML) files | Generates a ready-to-fill `<CodeSnippet>` block to quickly create new shortcuts |

## How to Install

### Option 1: One-Click Installer (Recommended)
1. Click the green **`<> Code`** button at the top of this page and select **Download ZIP**.
2. Extract the ZIP folder.
3. Double-click **`install.bat`** (automatically installs both C# and XML snippets into Visual Studio).
4. Open any `.cs` file in Visual Studio, type **`empclass`**, and press **`Tab`** twice (`Tab` + `Tab`).

### Option 2: Manual Import via Visual Studio
1. Download `EmpClass.snippet`.
2. Open **Visual Studio** and go to **Tools > Code Snippets Manager...** (`Ctrl + K, Ctrl + B`).
3. Change the **Language** dropdown at the top from *ASP.NET Web Forms* to **CSharp**, click **Import...**, select `EmpClass.snippet`, and choose **My Code Snippets**.
4. *(Optional for `sot`)* Change the **Language** dropdown to **XML**, click **Import...**, select `EmpClass.snippet`, and choose **My XML Snippets**.

## How to Add More Snippets (For Classmates & Teacher)
1. Open `EmpClass.snippet` in Visual Studio and place your cursor in the blank space **above** the `sot` block (and before `</CodeSnippets>`).
2. Press **`Ctrl + K, Ctrl + X`** → select **My XML Snippets** → select **Quick Shortcut Creator** (or press **Enter**). *(Note: XML files use `Ctrl + K, Ctrl + X` instead of `Tab + Tab`.)*
3. Type your new shortcut word, press **`Tab`**, paste your C# code, and press **`Enter`**.
4. Save the file and click **Add file > Upload files** (or the pencil icon `✏️`) in this repository to share your updated snippet with everyone!
