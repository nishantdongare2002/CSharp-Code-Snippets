# CSharp-Code-Snippets

Reusable C# code snippets for Visual Studio (with one-click installer).

## Available Snippets

| Shortcut | File | Description |
| :--- | :--- | :--- |
| `empclass` | `EmpClass.snippet` | Creates an `Emp` class with `Id`, `Name`, `Address`, and `EmpDetails()` |
| `hrushi` | `EmpClass.snippet` | Generates a sample `List<Emp>` (`allEmps`) with 5 employee records |

## How to Install

### Option 1: One-Click Installer (Recommended)
1. Click the green **`<> Code`** button at the top of this page and select **Download ZIP**.
2. Extract the ZIP folder.
3. Double-click **`install.bat`**.
4. Open any `.cs` file in Visual Studio, type **`empclass`** or **`hrushi`**, and press **`Tab`** twice (`Tab` + `Tab`).

### Option 2: Manual Import via Visual Studio
1. Download `EmpClass.snippet`.
2. Open **Visual Studio** and go to **Tools > Code Snippets Manager...** (`Ctrl + K, Ctrl + B`).
3. Change the **Language** dropdown at the top from *ASP.NET Web Forms* to **CSharp**.
4. Click **Import...**, select `EmpClass.snippet`, choose **My Code Snippets**, and click **Finish > OK**.

## How to Add More Snippets (For Classmates & Teacher)
1. Create a new `.snippet` file (or add another `<CodeSnippet>` block inside `EmpClass.snippet`).
2. Click **Add file > Upload files** in this repository (or open a Pull Request) to share your snippet with everyone!
