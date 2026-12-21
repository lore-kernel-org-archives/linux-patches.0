Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873356;
	b=VDYGNO7fq9oB2mqFZhqYOP8MN70+ZJPBplNuP4EygA0jE3TVDXXct6wllXxJDGVUSW4+
	 50WzYgjObgYjsr5i/BYVN5gc8ds2cA1U+BXHd9Jm55sAnakMkcDUJPRw1m15p+Xgl2Naf
	 qFJdihblgqSoGSwu9qYV6NQLccBuoZOIbQJ6qF9eJQgCz0cC3wvBELFrQcsHUIeQgg9E0
	 IW9lqwGBjgOQEd7qVuVxBpiyZ2lWojr0wdIFdzu2BjTRThJgcdQEHsIfiVJEUVWs7hVw9
	 kpPkRv14kHNd2efo7DTQ7gaqQcuyS6FWC2eTA4e9LihUDgv+ZR5dk9AJveWdWnBxRvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=59+arzGddwptYK9N/QMVJIH0cM6HFA0IWhVBM0wMsKM=;
	b=I0na6Qmvf59tVmd9bE/cLTmO1lzYUXa06qrWsQ/75dmN4bnujbclzVd3sEZblPmB92tv
	 26aSE7XdJigvCOTx6c+yWpr6hMcpE8X55SEzzPRfdT9RXz7gnRAUqzZncKsZY2hvTqnJH
	 7SEgnsFulNYi3rLp2x13ugoHFLLFSOFsB7ep8MGTyQtIePnTLFifw6gg7RgZuWFsHmVed
	 f1bg1eAA/iEpO2EhB9JrexsFt2E8P6nXGpCTxGlnJewKK4CkZPbHDgIKyG6ahkCMQ1kqp
	 ayILefEw9C7wu5yenuM0X5uYUeieLnb6X5QswZh4/VqO88upVFoVxZII5h1yS55hpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5NWTtXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A06606BA52;
	Mon, 21 Dec 2026 17:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5NWTtXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B4E1F000E8;
	Mon, 21 Dec 2026 17:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873355;
	bh=59+arzGddwptYK9N/QMVJIH0cM6HFA0IWhVBM0wMsKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e5NWTtXGGpiypWYnwfDyEk29qEGg/ZFxaWEMArRopVQMvBcHxRysJ1m/7xAIDDrmG
	 JTnrDEJMPwzO9hqkjCC+wEqfhUOasqk4Hbf33bbT7i0m+vAg23gwCNsXQHwg4+BnDu
	 6gWbdqNVmtu2+keI65y96v9ytnal+iRquO/sN3q/Vnjfz3jGajdz8Pf5/aBpyvA4F9
	 B5nDplXXkshhLQ5xgWwUtVfpmx9ANvR8K12AgFdXOK3boRcw0xxAoO6HtWyZ1FpatC
	 TdHAUz66+Hcq/bBz1UV5nT6goTKYBVvVC9+4khztGtpdexDXhb7y8rUsaU9X+j00dZ
	 S2wwJDgoUdM7Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hristos Nenkov <nenkov2004@gmail.com>,
	Lakshita Jain <lakshita.jain@databricks.com>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	miklos@szeredi.hu,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] fuse: preserve daemon-owned ACL permission decisions
Date: Mon, 21 Dec 2026 11:50:02 -0500
Message-ID: <20261221171316.1184659-87-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Hristos Nenkov <nenkov2004@gmail.com>

[ Upstream commit cd8e8729bea39cf237297ee9a973350ba4458b98 ]

FUSE daemons without default_permissions historically handled POSIX ACL
ownership decisions themselves. The generic ACL owner check prevents
non-owner ACL changes from reaching these daemons.

Add IOP_SET_ACL_OWNER_CHECK so a filesystem can perform the owner check
in ->set_acl(). Set it on FUSE inodes and check ownership in fuse_set_acl()
when default_permissions is enabled. FUSE_POSIX_ACL also enables
default_permissions, so it needs no separate check.

Other filesystems retain the generic ownership check.

Reported-by: Lakshita Jain <lakshita.jain@databricks.com>
Link: https://lore.kernel.org/all/CALE1rk6tGt_Pe7CpFL1NSTgugVpXLH_iguO2D9VsAVHn1p-02w@mail.gmail.com/
Suggested-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
Link: https://patch.msgid.link/CAO7_G+xaooz=gYyO5kw3Qbz+1MF=TUD-XQpAy33ETSX2xBVQ-w@mail.gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a real FUSE regression in the 7.3.6 tree: non-owners get `EPERM`
on POSIX ACL updates before the daemon can decide. The fix is small,
matches the existing `default_permissions` model, and should be
backported.

The checkout is **v7.3.6-9106-gd1461b6bd0c5b** (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The candidate is `f01ea31da7403`. At the
`v7.3.6` tag, `set_posix_acl()` still rejects every non-owner before
`->set_acl()` runs. The code this patch needs (`SB_POSIXACL` on every
FUSE superblock, `fuse_set_acl()`, `fc->default_permissions`, and a free
`i_opflags` bit `0x0200`) is already in this tree.

## Phase 1: Commit message

**Step 1.1.** Record: [fuse] [preserve] daemon-owned POSIX ACL
permission decisions. The subject does not say "fix", but the body
describes a permission check that blocks a previously allowed operation.

**Step 1.2.** Record:
- Reported-by: Lakshita Jain <lakshita.jain@databricks.com>
- Link: https://lore.kernel.org/all/CALE1rk6tGt_Pe7CpFL1NSTgugVpXLH_iguO
  2D9VsAVHn1p-02w@mail.gmail.com/
- Suggested-by: Christian Brauner <brauner@kernel.org>
- Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
- Link: https://patch.msgid.link/CAO7_G+xaooz=gYyO5kw3Qbz+1MF=TUD-
  XQpAy33ETSX2xBVQ-w@mail.gmail.com
- Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
- No Fixes: tag and no Cc: stable (expected for this review). Sasha
  Levin's sign-off and the upstream-commit marker are pipeline metadata
  and are not treated as a selection signal.
- Notable: a named production reporter, the VFS maintainer suggested the
  approach and applied it.

**Step 1.3.** Record: FUSE daemons mounted without `default_permissions`
used to decide who may change POSIX ACLs. `set_posix_acl()`'s generic
`inode_owner_or_capable()` check returns `-EPERM` first, so the daemon
never sees the request. Symptom is a failed ACL update for a non-owner.
`FUSE_POSIX_ACL` already forces `default_permissions`, so that mode
keeps the owner check inside `fuse_set_acl()`. Other filesystems keep
the VFS check.

**Step 1.4.** Record: This is a bug fix, not a hidden cleanup. It moves
an existing owner check so FUSE can skip it only when the daemon is
already the permission authority.

## Phase 2: Diff

**Step 2.1.** Record: 4 files, +19/−1.
- `fs/fuse/acl.c`: `fuse_set_acl()`
- `fs/fuse/inode.c`: `fuse_init_inode()`
- `fs/posix_acl.c`: `set_posix_acl()`
- `include/linux/fs.h`: new `IOP_SET_ACL_OWNER_CHECK` (`0x0200`)
- Scope: single-purpose VFS opt-out plus the one FUSE caller. No new
  syscall or userspace API.

**Step 2.2.** Record:
- `set_posix_acl()`: before, every inode failed with `-EPERM` unless the
  caller was owner or capable. After, that check runs only when
  `IOP_SET_ACL_OWNER_CHECK` is clear. The default-ACL-on-non-directory
  check and `posix_acl_valid()` stay in front of `->set_acl()`.
- `fuse_init_inode()`: every new FUSE inode sets the flag.
  `inode_init_always_gfp()` zeroes `i_opflags` at allocation;
  `fuse_init_inode()` runs later, before `unlock_new_inode()`.
- `fuse_set_acl()`: if `fc->default_permissions` and the caller is not
  owner/capable, return `-EPERM`. Otherwise the existing
  setxattr/removexattr path runs. This is the same split
  `fuse_do_setattr()` already makes with `ATTR_FORCE`.

**Step 2.3.** Record: Logic/correctness regression. Since `318e66856dde`
("xattr: use posix acl api"), `setxattr("system.posix_acl_*")` goes
through `do_set_acl()` → `vfs_set_acl()` → `set_posix_acl()`. Before
that, a FUSE mount without `FUSE_POSIX_ACL` used the catch-all
`fuse_xattr_set()` handler. `xattr_permission()` still places no VFS
restriction on `system.*`, so the daemon saw the write. `facd61053cff1`
restored pass-through for those daemons but left the owner check in
front. On this tree every FUSE superblock sets `SB_POSIXACL`
(`fs/fuse/inode.c` line 1828), so `IS_POSIXACL()` is true and the owner
check is what rejects the call. `FUSE_POSIX_ACL` still sets both
`fc->default_permissions` and `fc->posix_acl` together (lines
1382–1384).

**Step 2.4.** Record: The fix is obviously correct and minimal.
Filesystems that do not set the flag are unchanged. FUSE with
`default_permissions` still returns `-EPERM` for non-owners, now inside
`fuse_set_acl()`. The only behavior change is the one the regression
removed: without `default_permissions`, the daemon decides. The flag is
set once at inode init, not on a hot path, and `0x0200` was unused
before this commit. Regression risk is low.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on `v7.3.6:fs/posix_acl.c` shows the
owner check present since `2aeccbe957d0` (Christoph Hellwig, 2013), last
touched for idmap by `01beba7957a2` (Brauner, 2023). It did not block
FUSE daemons until POSIX ACL xattrs stopped using `fuse_xattr_set()`.
That switch is `318e66856dde`, which is an ancestor of `HEAD`.
`facd61053cff1` (Brauner, 20 Jan 2023, "fuse: fixes after adapting to
new posix acl api") is also an ancestor and documents the same
compatibility goal.

**Step 3.2.** Record: No Fixes: tag. The introducing change is
`318e66856dde`, verified in this tree. The pre-change `fuse_xattr_set()`
forwarded the xattr with no owner check; `posix_acl_xattr_set()` did
call `set_posix_acl()` and therefore did check, but that handler was
only installed for `FUSE_POSIX_ACL` mounts, which already imply
`default_permissions`.

**Step 3.3.** Record: Standalone. Not "patch X/Y". The next commit on
these files, `95cbdd37babf7` ("fuse: don't take a lookup count on the
root inode"), does not touch the flag or `fuse_set_acl()`.

**Step 3.4.** Record: Hristos Nenkov has this one FUSE commit in this
tree. Christian Brauner rewrote the approach in review, tested the
reporter's reproducer, and applied v2. Miklos Szeredi was on the
recipient list.

**Step 3.5.** Record: No prerequisite commit beyond code already in
v7.3.6. `fuse_set_acl(struct mnt_idmap *)` in this tree has no `const`;
the applied diff matches that signature. The patch can stand alone.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c f01ea31da7403` matched patch-id
`8e43f1f1e7e1566c50d3ed9b65eb2d9329e818a9`.
- v1 RFC, 13 Nov 2026: https://patch.msgid.link/CAO7_G+ypR12OwOiwnrqXDAC
  9zoboTMn_qLoASfJqYP3H83Vk5A@mail.gmail.com
- v2, 17 Nov 2026 (the committed text):
  https://patch.msgid.link/CAO7_G+xaooz=gYyO5kw3Qbz+1MF=TUD-
  XQpAy33ETSX2xBVQ-w@mail.gmail.com
- Brauner rejected the extra v1 checks (mount-caller restriction and
  waiting for `FUSE_INIT`) and supplied the smaller diff, noting it
  survives the reproducer:
  https://lore.kernel.org/all/20261117-tanzpaar-dreihundert-
  attentat-6f03576b56c9@brauner/
- v2 was applied to `vfs/vfs.git` `vfs.fixes` on 18 Nov 2026:
  https://git.kernel.org/vfs/vfs/c/830f05167ee7
- No NAKs in the saved thread.

**Step 4.2.** Record: Recipients included Brauner, Miklos Szeredi, Al
Viro, Jan Kara, Seth Forshee, the reporter, linux-fsdevel, fuse-devel,
and regressions@lists.linux.dev.

**Step 4.3.** Record: The report is titled "[REGRESSION] fuse: non-owner
POSIX ACL writes get EPERM before reaching daemons without
default_permissions (since 6.2)". On a passthrough FUSE mount with
`uid=0,gid=0` and without `default_permissions`, an unprivileged user
sees `sed -i` fail with "preserving permissions ... Operation not
permitted" and `install -m 644` fail. `chmod` works. The daemon log
shows no `SETXATTR`. Reported on Ubuntu 7.0 and on 6.8 production hosts
at Databricks. One reporter, a concrete reproducer, and a common-tool
failure.

**Step 4.4.** Record: Single patch, not a series. v2 is the latest
revision and is what was applied. v1's extra logic was dropped at the
maintainer's request.

**Step 4.5.** Record: The report and the review were copied to
regressions@lists.linux.dev. A lore search of the stable archive URL
returned 404, so there is no verified stable-list discussion. That
absence is not a reason to reject the fix.

## Phase 5: Call paths

**Step 5.1.** Record: `set_posix_acl()`, `fuse_set_acl()`,
`fuse_init_inode()`.

**Step 5.2.** Record: `set_posix_acl()` is called from `vfs_set_acl()`
and `vfs_remove_acl()` in `fs/posix_acl.c`, and from nfsd (`nfs2acl.c`,
`nfs3acl.c`, `vfs.c`) and ksmbd. The syscall path is `setxattr` →
`do_setxattr()` → `do_set_acl()` when `is_posix_acl_xattr()` is true
(`fs/xattr.c`). `fuse_set_acl` is the `.set_acl` method for FUSE file
and directory inode operations (`fs/fuse/dir.c`). This is a normal
userspace `setxattr` path, which is what `sed -i` and `install` hit. Not
interrupt context.

**Step 5.3.** Record: `fuse_set_acl()` calls `inode_owner_or_capable()`,
`fuse_is_bad()`, `fuse_no_acl()`, `posix_acl_to_xattr()`,
`fuse_setxattr()` / `fuse_removexattr()`, and, only when `fc->posix_acl`
is set, `forget_all_cached_acls()` and `fuse_invalidate_attr()`.
`may_write_xattr()` still runs in `vfs_set_acl()` before
`set_posix_acl()`, so immutable and append-only inodes stay rejected.

**Step 5.4.** Record: Reachable from an unprivileged `setxattr` on a
FUSE mount. The reporter's reproducer confirms the path is taken and
that the request never reaches userspace.

**Step 5.5.** Record: Only FUSE sets `IOP_SET_ACL_OWNER_CHECK`. The
parallel for chmod/chown is `fuse_do_setattr()` setting `ATTR_FORCE`
when `!fc->default_permissions`, which makes `setattr_prepare()` skip
the same owner check. No sibling filesystem was left with the old FUSE
xattr bypass.

## Phase 6: This tree

**Step 6.1.** Record: The bug is in this tree. `v7.3.6:fs/posix_acl.c`
still has the unconditional `inode_owner_or_capable()` check.
`318e66856dde` and `facd61053cff1` are ancestors of `HEAD`. Upstream
object `cd8e8729` is not an ancestor; the behavior this patch fixes is
the v7.3.6 behavior.

**Step 6.2.** Record: Clean apply. The local diff matches Brauner's
reviewed diff, with `struct mnt_idmap *` instead of `const struct
mnt_idmap *`, which is this tree's `fuse_set_acl()` prototype.
`IOP_FLCTX` is `0x0100` and `0x0200` was free on the parent.

**Step 6.3.** Record: No earlier fix for this owner check in
`fs/posix_acl.c` or `fs/fuse/acl.c`. `git log --grep` was limited to
those paths.

## Phase 7: Subsystem

**Step 7.1.** Record: FUSE plus the shared POSIX ACL helper.
Criticality: IMPORTANT. It affects FUSE users, not every filesystem.
`set_posix_acl()` is shared, but the new branch is taken only when a
filesystem sets the flag, and only FUSE does.

**Step 7.2.** Record: FUSE and the VFS ACL code are actively maintained
(Brauner's 2023 ACL API fix is in this tree, and later FUSE commits are
on this branch). The broken behavior dates from v6.2 and is still
present at v7.3.6.

## Phase 8: Impact and risk

**Step 8.1.** Record: FUSE-specific. Any host-mounted FUSE daemon that
does not negotiate `FUSE_POSIX_ACL` and is not mounted with
`default_permissions`, and that presents files as owned by someone other
than the caller. `virtiofs` forces `default_permissions`, so it keeps
the kernel owner check. In a non-init user namespace, `fuse_no_acl()`
still returns `-EOPNOTSUPP` when `FUSE_POSIX_ACL` is off.

**Step 8.2.** Record: Trigger is a non-owner `setxattr`/`removexattr` of
`system.posix_acl_access` or `system.posix_acl_default`. `sed -i` and
`install -m` do this while preserving permissions. An unprivileged user
can trigger it. Timing is not involved.

**Step 8.3.** Record: Failure mode is a wrong `-EPERM`. The daemon never
sees the update, so tools that preserve ACLs fail even when the daemon
would allow the write. Severity is HIGH as a user-visible regression of
ordinary file operations, not a panic or corruption.

**Step 8.4.** Record: Benefit is high for the affected FUSE mounts: it
restores the documented model that, without `default_permissions`, the
filesystem implements its own access policy
(`Documentation/filesystems/fuse/fuse.rst`). Risk is low: about 20
lines, owner enforcement unchanged for every non-FUSE filesystem and for
FUSE with `default_permissions`, and the maintainer tested the
reproducer. nfsd still calls `fh_verify(..., NFSD_MAY_SATTR)` before
`set_posix_acl()`.

## Phase 9: Synthesis

**Step 9.1.** For: regression since v6.2, still in v7.3.6, real
`sed`/`install` breakage, production report, same policy as
`ATTR_FORCE`, other filesystems unchanged, maintainer-written and
tested, v2 is the applied revision, prerequisites are in this tree,
clean apply.

Against: it relaxes a kernel check. That relaxation is limited to FUSE
inodes and only when `default_permissions` is off, which is the mode
where the daemon is already trusted for chmod and chown. It is not a
crash or memory-safety bug.

Unresolved: the final mainline hash was not fetched from kernel.org.
Lore shows Brauner applied this exact diff to `vfs.fixes`. No stable-
list thread was found.

**Step 9.2.** Stable-rules checklist:
1. Obviously correct and tested? **PASS**. The diff is the one Brauner
   tested against the reproducer and applied.
2. Fixes a real bug that affects users? **PASS**. Non-owner ACL updates
   fail before they reach the daemon; `sed -i` and `install` fail.
3. Important issue? **PASS**. Filed as a regression, reproduced, seen on
   production 6.8 and on 7.0. Wrong `EPERM` on a common path, not a
   theoretical race.
4. Small and contained? **PASS**. +19/−1 across four files, well under
   100 lines.
5. No new features or APIs? **PASS**. Internal inode flag only.
   Userspace behavior returns to the pre-6.2 FUSE contract.
6. Applies to this tree? **PASS**. The buggy check and the FUSE helpers
   are in v7.3.6, and the patch matches this tree's prototypes.

**Step 9.3.** Record: Not a device ID, quirk, devicetree, build, or
documentation exception. It qualifies as a normal regression fix.

**Step 9.4.** Backport it to this 7.3.6 tree. The kernel is enforcing
ownership for POSIX ACL writes on FUSE mounts that explicitly delegated
permission checks to the daemon, so standard tools fail and the daemon
never sees the request. The change puts that decision back next to the
existing `default_permissions` check and leaves every other filesystem
on the old path.

Verification:
- [Phase 1] Parsed the message: Reported-by Lakshita Jain, Suggested-by
  Christian Brauner, two lore/msgid links, no Fixes: tag.
- [Phase 2] `git show f01ea31da7403`: +19/−1 in `fs/fuse/acl.c`,
  `fs/fuse/inode.c`, `fs/posix_acl.c`, `include/linux/fs.h`.
- [Phase 2] Read `fuse_set_acl()`, `set_posix_acl()`, and
  `fuse_init_inode()` in the tree; the owner check is conditional on
  `fc->default_permissions`.
- [Phase 2] `may_write_xattr()` still runs from `vfs_set_acl()` and only
  rejects immutable, append-only, and unmapped ids.
- [Phase 3] `git blame` on `v7.3.6:fs/posix_acl.c`: owner check from
  `2aeccbe957d0`, idmap update `01beba7957a2`.
- [Phase 3] `git merge-base --is-ancestor 318e66856dde HEAD` and
  `facd61053cff1 HEAD`: both ancestors.
- [Phase 3] Pre-API `fs/fuse/xattr.c`: `fuse_xattr_set()` has no owner
  check; `posix_acl_*` handlers are only on the `FUSE_POSIX_ACL` table.
- [Phase 3] `git show 318e66856ddec^:fs/posix_acl.c`: `set_posix_acl()`
  already contained `inode_owner_or_capable()`.
- [Phase 3] `FUSE_POSIX_ACL` sets `fc->default_permissions = 1` and
  `fc->posix_acl = 1` together (`fs/fuse/inode.c`).
- [Phase 3] `SB_POSIXACL` is set for every FUSE superblock
  (`fs/fuse/inode.c` line 1828).
- [Phase 3] Parent of the candidate: `IOP_FLCTX` is `0x0100`, `0x0200`
  unused. `i_opflags` is cleared in `inode_init_always_gfp()` before
  `fuse_init_inode()`.
- [Phase 4] `b4 dig -c f01ea31da7403`: v1 and v2; v2 is the applied
  patch.
- [Phase 4] `b4 dig -w`: Brauner, Szeredi, Viro, Kara, Forshee,
  reporter, fsdevel, fuse-devel, regressions.
- [Phase 4] Fetched the bug report: `sed -i` and `install -m 644` return
  `EPERM`, no `SETXATTR` in the daemon log, seen on 6.8 and 7.0.
- [Phase 4] Fetched Brauner's v1 reply: extra checks dropped, smaller
  diff tested on the reproducer.
- [Phase 4] Read the v2 reply from the saved mbox: applied to
  `vfs.fixes` as `830f05167ee7`.
- [Phase 4] Direct lore fetch of the v2 reply URL returned 403; the mbox
  copy was used instead.
- [Phase 5] `git grep set_posix_acl`: `vfs_set_acl`, `vfs_remove_acl`,
  nfsd, ksmbd. `do_setxattr()` routes POSIX ACL names to `do_set_acl()`.
- [Phase 6] `git describe HEAD`: `v7.3.6-9106-gd1461b6bd0c5b`. `make
  kernelversion`: 7.3.6.
- [Phase 6] `v7.3.6:fs/posix_acl.c` still has the unconditional owner
  check. Upstream `cd8e8729` is not an ancestor of `HEAD`.
- [Phase 6] Later commit `95cbdd37babf7` does not touch the new flag.
- [Phase 8] `Documentation/filesystems/fuse/fuse.rst`: without
  `default_permissions`, FUSE does not check file access permissions.
- UNVERIFIED: Did not fetch mainline to confirm the final SHA
  `cd8e8729`. The lore thread shows this diff was applied to
  `vfs.fixes`.
- UNVERIFIED: No stable-list discussion found (lore stable search
  returned 404).

**YES**

 fs/fuse/acl.c      | 9 +++++++++
 fs/fuse/inode.c    | 6 ++++++
 fs/posix_acl.c     | 3 ++-
 include/linux/fs.h | 2 ++
 4 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/acl.c b/fs/fuse/acl.c
index 31fb50e16aed7..07c47e335a150 100644
--- a/fs/fuse/acl.c
+++ b/fs/fuse/acl.c
@@ -98,6 +98,15 @@ int fuse_set_acl(struct mnt_idmap *idmap, struct dentry *dentry,
 	const char *name;
 	int ret;
 
+	/*
+	 * Without default_permissions the server does all permission
+	 * checking, including who may change POSIX ACLs. That's the same
+	 * thing fuse_do_setattr() does for chmod() and chown() by passing
+	 * ATTR_FORCE.
+	 */
+	if (fc->default_permissions && !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	if (fuse_is_bad(inode))
 		return -EIO;
 
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index ef3c7fac4e83c..ce62cf712f8b2 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -430,6 +430,12 @@ static void fuse_init_inode(struct inode *inode, struct fuse_attr *attr,
 	 */
 	if (!fc->posix_acl)
 		inode->i_acl = inode->i_default_acl = ACL_DONT_CACHE;
+	/*
+	 * Whether the kernel or the server decides who may change POSIX ACLs
+	 * depends on default_permissions which FUSE_POSIX_ACL turns on during
+	 * FUSE_INIT. So fuse_set_acl() does the owner check, not the vfs.
+	 */
+	inode->i_opflags |= IOP_SET_ACL_OWNER_CHECK;
 }
 
 static int fuse_inode_eq(struct inode *inode, void *_nodeidp)
diff --git a/fs/posix_acl.c b/fs/posix_acl.c
index 18b302f941743..43fba16dad3b8 100644
--- a/fs/posix_acl.c
+++ b/fs/posix_acl.c
@@ -949,7 +949,8 @@ set_posix_acl(struct mnt_idmap *idmap, struct dentry *dentry,
 
 	if (type == ACL_TYPE_DEFAULT && !S_ISDIR(inode->i_mode))
 		return acl ? -EACCES : 0;
-	if (!inode_owner_or_capable(idmap, inode))
+	if (!(inode->i_opflags & IOP_SET_ACL_OWNER_CHECK) &&
+	    !inode_owner_or_capable(idmap, inode))
 		return -EPERM;
 
 	if (acl) {
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 0296f1f98986e..8be10bfa24928 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -627,6 +627,8 @@ is_uncached_acl(struct posix_acl *acl)
 #define IOP_CACHED_LINK		0x0040
 #define IOP_FASTPERM_MAY_EXEC	0x0080
 #define IOP_FLCTX		0x0100
+/* ->set_acl() does the owner check itself */
+#define IOP_SET_ACL_OWNER_CHECK	0x0200
 
 /*
  * Inode state bits.  Protected by inode->i_lock
-- 
2.53.0

