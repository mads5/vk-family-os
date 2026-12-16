# Local secrets (never commit)

This directory is **gitignored** except for this README and `*.example` files.

## Lab password (disposable VMs only)

```bash
cp secrets/lab-password.example secrets/lab-password
# edit secrets/lab-password to your disposable lab password
chmod 600 secrets/lab-password
```

Or export for one session:

```bash
export VK_LAB_PASSWORD='your-lab-password'
```

Must match the hash in `users/owner` / `users/family` (`initialHashedPassword`).  
Rotate before any real household machine.
