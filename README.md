````markdown
# cPanel Disk Usage Checker

Displays cPanel accounts using more than **90% disk quota**.

The script:
- Excludes suspended accounts
- Skips unlimited quota users
- Calculates disk usage percentage
- Shows accounts above 90% usage
- Works on cPanel servers via `uapi`

---

## Requirements

- cPanel server
- Root privileges
- `uapi` command available
- `bc` installed

---

## Usage

### Step 1: Download the Script

Download the script using **wget** or **curl**.

Using wget:

```bash
wget https://raw.githubusercontent.com/waytohost/cPanel/main/cpanelduc.sh -O cpanelduc
````

Using curl:

```bash
curl https://raw.githubusercontent.com/waytohost/cPanel/main/cpanelduc.sh -o cpanelduc
```

---

### Step 2: Make it Executable

```bash
chmod +x cpanelduc
```

---

### Step 3: Run the Script

```bash
./cpanelduc
```

---

## Quick Setup (One Command)

```bash
wget https://raw.githubusercontent.com/waytohost/cPanel/main/cpanelduc.sh -O cpanelduc && chmod +x cpanelduc && ./cpanelduc
```

---

## Example Output

```
Show Accounts Over 90% Disk Usage
excluding suspended accounts...
excluding ulimited quota accounts...

=========== Result ===============
==================================
Disk usage(%)   Username
----------------------------------
92.238  %  =  mcdcomercial
92.632  %  =  hcareconcepts
----------------------------------
```

---

## Repository

[https://github.com/waytohost/cPanel](https://github.com/waytohost/cPanel)

```
```