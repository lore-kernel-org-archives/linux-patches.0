Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873714;
	b=uyLdj1ZzWUYfjFk23+OBjmcwC6DqZ+3P0tAu7S/2xD3xUfiuLW8+tJtoUJvj2cnF+ZVa
	 O00Kh5r0wdO092t18F1teoiBiyVb2QHxfqcD7FJrRhQDxueFxyPwa9pGjka++peozFbXk
	 7HlptLInQHkwRMOqf3cT9bBodcK94gk908pjspiXTWmaNvUN4fYoHcRa+saECOV1dj73t
	 mgm7hZV98Y/Xg9h8s+MMhprupLCywA+CRhuAbdZ7FS5Smqt+j+2sbEsukDgfp7iG/h0ow
	 aPRfgFP6AHpBcIqFs6fQi0wXyiuCH5eSdpaiwf9oS2HNGIe7fIKfuTfALElONyzfHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y/c8ZXL5/8bnlrfz7wuMBtGMkkB+cZ9DiesLSKrsUT8=;
	b=msooWzrT4iyckwTBWmlop8D5vu1RlD1jirJQFQkzqhj1iuBUEcdVvDPTCQoGc3ENzXi6
	 qi17eHgGTH1VwzCDrDm0aAUwnZSTWL0UaxCaqMZwbp+8/KQuH8dXQhNyCbtyU/TlnaWVM
	 gqHYSGLIRYIzQasIw3E2LSJ9PMX55x84/oZklUf2YCq20RufMq1gvVY56Plc8KAe5yqA8
	 U7vJZMeikYMegiWTYlLKr+0UZZjzOgIDk9+NQX5xM/PiYM0kfGjw4caRf675SQFM88Uqs
	 QAmhWbCVUpSyfEMBlQICb+I9B7Q7IebyQ1HRHeX0pu4EpnU4NCJAQYkk/pAL4qhtr8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzvmnxzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BE3607EB29;
	Mon, 21 Dec 2026 17:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzvmnxzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F99F1F000D9;
	Mon, 21 Dec 2026 17:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873714;
	bh=Y/c8ZXL5/8bnlrfz7wuMBtGMkkB+cZ9DiesLSKrsUT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzvmnxzS27HB6hI6coRJUGkYBSdOzL01yZQuqn5glxvTgL14apNbDxQJQhfHbXlKf
	 bum2tSbcfE85gPTdbWs++XaCn/DfyUMg+w00n7TaED+gOJ4956KCFlA5zlTrpuhAI9
	 UoUt77kwjXBvsp31Rn74MSqlHDJt61CprxtSMvxbJJYkQ/plSjt6pMajQgfkPrY1da
	 FL5fbS5bimNqNoem7fCixdRWJT4UfQbVuSgo+SMnJQaQaRaqc4VF4zFgACuAaQKtF9
	 66VDjaUVDWY9HgfDMyBmVt3r2KPpcnoJ0qchk3wRqFIauVmAomScadRY4QVgK97VRW
	 DNipD8iEFHEGg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Niklas Cassel <cassel@kernel.org>,
	syzbot+891c7b195b408052e519@syzkaller.appspotmail.com,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	damien.lemoal@opensource.wdc.com,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ata: ata_generic: Do not bind to devices that are not IDE controllers
Date: Mon, 21 Dec 2026 11:53:16 -0500
Message-ID: <20261221171316.1184659-281-sashal@kernel.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit 29b8602629661391a7586503b71628faade45e30 ]

syzbot force-bound ata_generic to 0000:00:03.0 on a QEMU arm64 virt
machine. That device is a virtio-blk-pci device holding the root file
system, and it reports PCI class 0x010000, i.e. PCI_CLASS_STORAGE_SCSI.

QEMU gives the virtio-blk-pci device a legacy virtio I/O BAR0 and a 4 KiB
MSI-X BAR1, so both resources are non-empty, the port is not discarded,
and the device control register ends up in the middle of the MSI-X table.

The emulated device rejects the byte write, and arm64 reports the
resulting bus error as a fatal synchronous external abort:

  Internal error: synchronous external abort: 0000000096000050 [#1]  SMP
  pc : ata_sff_freeze+0x7c/0x90 drivers/ata/libata-sff.c:1606
  Call trace:
   ata_sff_freeze+0x7c/0x90
   ata_eh_freeze_port+0x34/0x5c
   ata_host_start+0x13c/0x228
   ata_pci_sff_activate_host+0x50/0x340
   ata_pci_init_one+0x19c/0x1d8
   ata_pci_bmdma_init_one+0x14/0x20
   ata_generic_init_one+0xc4/0x1ac
   local_pci_probe+0x40/0xa8
   pci_device_probe+0xd8/0x288
   really_probe+0xbc/0x2bc
   device_driver_attach+0x48/0xb4
   bind_store+0x7c/0xd8

Refuse devices which neither report the IDE class nor appear in our ID
table. Table entries keep binding as before, because some of the listed
controllers cannot be assumed to report the IDE class. A controller which
needs ata_generic but does not report the IDE class should get an ID table
entry, which is what the table is for.

Binding a driver to unrelated hardware requires root and is what
driver_override is meant to do, so this does not fix a privilege boundary.

This change only stops ata_generic from binding to a PCI device which it
has no reason to believe to be an IDE controller.

Reported-by: syzbot+891c7b195b408052e519@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/linux-ide/6a82bc54.10853dc7.22f513.001b.GAE@google.com/
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20260818094205.2672967-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is Linux 7.3.6. The fatal `ata_generic` misbind is present
here, and the upstream fix applies to this file as-is.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [ata] [Do not bind] Stop `ata_generic` from probing a PCI device
that is neither an IDE-class device nor one of its own ID-table entries.

**Step 1.2**
Record: Tags present:
- Reported-by: syzbot+891c7b195b408052e519@syzkaller.appspotmail.com
- Closes: https://lore.kernel.org/linux-
  ide/6a82bc54.10853dc7.22f513.001b.GAE@google.com/
- Reviewed-by: Damien Le Moal <dlemoal@kernel.org> (LIBATA maintainer)
- Link:
  https://lore.kernel.org/r/20260818094205.2672967-2-cassel@kernel.org
- Signed-off-by: Niklas Cassel <cassel@kernel.org> (LIBATA maintainer)
- No Fixes: tag and no Cc: stable tag (expected for this review; not
  treated as a negative signal)

The syzbot report is the only reporter. Upstream commit is
`29b8602629661391a7586503b71628faade45e30` (not in this tree).

**Step 1.3**
Record: syzbot set `driver_override` and wrote the device into
`ata_generic`'s `bind` attribute, attaching the driver to QEMU virtio-
blk-pci `0000:00:03.0` (class `0x010000`, `PCI_CLASS_STORAGE_SCSI`),
which held the root filesystem. Probe mapped BAR0/BAR1 as ATA command
and control blocks. The control-register write landed in the device's
MSI-X BAR. QEMU rejected the byte write, and arm64 turned that into a
fatal synchronous external abort in `ata_sff_freeze`. The author states
that binding unrelated hardware this way requires root and does not
cross a privilege boundary. The fix only refuses devices the driver has
no reason to treat as IDE controllers. Listed ID-table devices still
bind, including ones that do not report the IDE class.

**Step 1.4**
Record: This is an explicit bug fix, not a disguised cleanup. The
subject and body describe a reproduced fatal abort and the probe
rejection that stops it.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/ata/ata_generic.c`, +16/−0. Functions
touched: a forward declaration of `ata_generic[]`, and a new guard at
the start of `ata_generic_init_one()`. Single-file surgical fix.

**Step 2.2**
Record: Before, `ata_generic_init_one()` trusted the `pci_device_id` the
PCI core passed in. A `driver_override` or `new_id` match supplies a
synthetic ID with `driver_data == 0`, so the later `ATA_GEN_CLASS_MATCH`
/ `ATA_GEN_INTEL_IDER` checks do not reject it, and the function
continues into `ata_pci_bmdma_init_one()`. After, if `pci_match_id()`
does not find the device in the static table and `(dev->class >> 8) !=
PCI_CLASS_STORAGE_IDE` (`0x0101`), probe returns `-ENODEV` before any
BAR mapping or register write. Normal ID-table and IDE-class matches are
unchanged, because `pci_match_id()` hits the static table (specific IDs,
the Intel IDE-R entry, or the final `PCI_DEVICE_CLASS` IDE catch-all).

**Step 2.3**
Record: Logic / correctness fix on the probe path. Category: fatal MMIO
write to a non-ATA device during probe (synchronous external abort).
`pci_match_id()` is used on purpose: it ignores dynamic IDs, which is
what the comment in `drivers/pci/pci-driver.c` documents, and that is
the behavior this guard wants.

**Step 2.4**
Record: The guard is obviously correct against the ID table and
`pci_match_device()` in this tree. It does not take locks, does not
change the success path for table matches, and returns the same
`-ENODEV` the function already uses for devices it declines. Regression
surface: a root user who `new_id`s or `driver_override`s a controller
that is not in the table and does not report the IDE class will now get
`-ENODEV` instead of a probe. That is the fix. Real IDE-class devices
and every static table entry still bind under the existing checks.

## Phase 3: Git history

**Step 3.1**
Record: `ata_generic_init_one()` has been the probe hook since
`669a5db411d85` (Jeff Garzik, 2006). The class-match gate is from
`1529c69adce1e` (2010). `is_intel_ider()` is from `60039a5295b3d` (Alan
Cox, 2010). The current `return ata_pci_bmdma_init_one(..., (void
*)id->driver_data, 0)` is from `4f3075f629077` (Gary Guo, 2026-07-28),
which is in this tree. The missing rejection of non-IDE, non-table
devices has been the behavior of this probe for as long as
`driver_override` could force a match.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The bug is the absence of a
class/table check, not a single later commit.

**Step 3.3**
Record: Recent history of this file in this tree ends at `4f3075f629077`
("Don't store pci_device_id"), then `9986ce65bebb9` (constify the ID
table). Upstream `ata_generic.c` log shows `29b860262966` as the newest
commit on that file, with no follow-up. The submitted patch was a single
`[PATCH]`, applied as `[1/1]`. Message-id `...-1-cassel@kernel.org` does
not exist (404). Standalone, not a series that needs another patch
first.

**Step 3.4**
Record: Niklas Cassel is a LIBATA maintainer (`MAINTAINERS`). Recent
commits in `drivers/ata/` from him in this tree are real libata fixes
(NO_FUA quirk shadowing, SFF IRQ/PIO race, probe error-path cleanup).
Damien Le Moal, the other LIBATA maintainer, reviewed this patch.

**Step 3.5**
Record: No prerequisite commit. `pci_match_id()` is exported in this
tree. The static `ata_generic[]` table, the `PCI_CLASS_STORAGE_IDE`
catch-all, and `ata_generic_init_one()` all exist in the form the patch
edits. `git hash-object drivers/ata/ata_generic.c` is
`18ea740ca582938a257615720d813683245eb0b7`, the same blob the committed
diff indexes as `18ea740ca5829`.

## Phase 4: Mailing list and external research

**Step 4.1**
Record: Thread saved with `b4 mbox` for
`20260818094205.2672967-2-cassel@kernel.org` (7 messages). Lore HTML
itself is behind Anubis and was not fetched directly. One revision only;
the committed diff matches the submitted diff (16 lines). Damien Le
Moal: "Looks sensible to me" and Reviewed-by. He preferred the
class/table check over a suggested alternative that rejected non-I/O
BARs in `ata_resources_present()`. Niklas noted that a syzbot
`driver_override` of a completely unrelated device is a blunt test, and
that the patch is small enough to take so those reports stop. No NAK. No
reviewer asked for Cc: stable. Applied to libata `for-7.4` on
2026-08-31.

An automated review mentioned a pre-existing use-after-free if the
`pci_device_id` pointer were stored and later freed by `remove_id`. That
does not apply to the committed patch or to this tree: `4f3075f629077`
already stores `id->driver_data`, not the ID pointer.

**Step 4.2**
Record: Author and reviewer are the two LIBATA maintainers. The patch
went to linux-ide and was applied by Niklas Cassel.

**Step 4.3**
Record: syzbot bug "Internal error in ata_sff_freeze", extid
`891c7b195b408052e519`. Status: reported with a C reproducer on
2026-08-17. Label `prio:high`. Subsystem: ide. Fix commit recorded by
syzbot: `29b860262966`. Stack ends in `bind_store`. First crash ~105
days before the dashboard fetch, last ~92 days (stopped after the fix).
No human bugzilla reporter.

**Step 4.4**
Record: Not a multi-patch series. The BAR-type idea was discussion only
and was not applied. This patch stands alone.

**Step 4.5**
Record: No stable-list discussion retrieved. The thread does not
nominate or reject stable backport.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: Modified function: `ata_generic_init_one()`. Added declaration
of the existing `ata_generic` ID table.

**Step 5.2**
Record: Only caller is the PCI driver probe. Chain in this tree:
`bind_store()` (`drivers/base/bus.c`, mode `0200`) →
`device_driver_attach()` → `pci_device_probe()` → `__pci_device_probe()`
→ `pci_match_device()` → `pci_call_probe()` → `local_pci_probe()` →
`pci_drv->probe()`, which is `ata_generic_init_one()`. `driver_override`
is `DEVICE_ATTR_RW` on the PCI device. Both writes are root-owned sysfs.
Normal PCI enumeration also calls this probe, but only after
`pci_match_device()` hits the static table or a dynamic ID.

**Step 5.3**
Record: On the buggy path the function calls `ata_pci_bmdma_init_one()`
→ `ata_pci_init_one()` → `ata_host_start()` → `ata_eh_freeze_port()` →
`ata_sff_freeze()` → `ata_sff_set_devctl()` → `iowrite8()` at
`ap->ioaddr.ctl_addr`. That address is set in `ata_pci_sff_init_host()`
to `iomap[BAR1] | ATA_PCI_CTL_OFS` with `ATA_PCI_CTL_OFS = 2`.
`ata_resources_present()` only checks that BAR0 and BAR1 are non-empty,
which is true for the virtio legacy I/O BAR plus 4 KiB MSI-X BAR
described in the report. The byte write therefore hits that MSI-X BAR.

**Step 5.4**
Record: Reachable from root sysfs (`driver_override` + `bind`), which is
what syzbot did. Not reachable from an unprivileged syscall. Not on the
normal boot path for a virtio-blk root disk, because that device does
not match the ID table. `CONFIG_ATA_GENERIC` is tristate, "If unsure,
say N", and depends on `PCI && ATA_BMDMA`.

**Step 5.5**
Record: The same "non-empty BARs are treated as an ATA taskfile" pattern
lives in the shared helper `ata_pci_sff_init_host()`, used by other SFF
PCI drivers. This patch only guards `ata_generic`, which is the driver
whose table contains a class catch-all and which syzbot bound. No
sibling change is required for this fix to work.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). `drivers/ata/ata_generic.c` has the unfixed
`ata_generic_init_one()`: no `pci_match_id()` guard. `git merge-base
--is-ancestor 29b8602629661391a7586503b71628faade45e30 HEAD` exits 1.
The crash functions (`ata_sff_freeze`, `ata_eh_freeze_port`,
`ata_host_start`, `ata_pci_bmdma_init_one`, `bind_store`,
`pci_match_id`) are all present. `dev->class` is the 24-bit class code,
so `class >> 8` is the base/subclass comparison the patch uses. The
vulnerable code predates 7.3 by many releases.

**Step 6.2**
Record: Clean apply. The committed diff's preimage blob is the file in
this checkout. No context drift.

**Step 6.3**
Record: `git log --grep="not IDE" -- drivers/ata/ata_generic.c` is
empty. No other fix for this misbind is in this tree.

## Phase 7: Subsystem context

**Step 7.1**
Record: libata / parallel ATA, `drivers/ata/ata_generic.c`. Criticality:
PERIPHERAL. It claims a short list of old PCI IDE controllers, and only
claims every IDE-class device when `all_generic_ide` is set. The
failure, when triggered, is a kernel oops in the ATA helper path and can
touch another PCI device's BAR (in the report, the root virtio-blk
device).

**Step 7.2**
Record: libata is actively maintained (several Cassel fixes already in
this tree). `ata_generic.c` itself is quiet: two commits in 2024–2026
before this fix, both mechanical, after a long gap.

## Phase 8: Impact and risk

**Step 8.1**
Record: Config-specific (`CONFIG_ATA_GENERIC`) and trigger-specific.
Users who never force-bind the driver are unaffected. The machines that
hit it lose the kernel.

**Step 8.2**
Record: Trigger is root writing `driver_override` and then `bind`.
Syzbot has a C reproducer. An unprivileged user cannot write those
files. It is not a boot-time or normal I/O path.

**Step 8.3**
Record: Failure mode is a fatal synchronous external abort (oops,
`[#1]`) while probing. The write is into another device's MMIO.
Severity: CRITICAL when triggered, with a narrow trigger.

**Step 8.4**
Record: Benefit is stopping a reproducible fatal oops and an MMIO write
into whatever device root bound. Risk is low: 16 lines, one early
`-ENODEV`, success path for real table entries unchanged, maintainer-
reviewed, still present unchanged on mainline. Benefit outweighs risk
for a stable tree that already contains this driver.

## Phase 9: Synthesis

**Step 9.1**
For: reproduced syzbot oops with a stack and a C reproducer;
`prio:high`; fatal arm64 external abort; MMIO write into a non-ATA BAR
(the root disk in the report); 16-line probe guard; reviewed by Damien
Le Moal and written by the other LIBATA maintainer; no follow-up fix
needed; preimage matches this tree exactly; normal IDE binding
preserved.

Against: requires root `driver_override`/`bind`; the author describes
the syzbot case as a blunt misbind and says it is not a privilege-
boundary fix; `CONFIG_ATA_GENERIC` is off by default;
`new_id`/`driver_override` of a non-IDE device that is not in the static
table will start returning `-ENODEV`.

Unresolved: the full syzbot C reproducer source was not downloaded. The
stack and the code path are enough to confirm the mechanism. No stable-
list thread was found.

**Step 9.2**
1. Obviously correct and tested? PASS. The condition matches the ID
   table and `pci_match_device()` behavior; maintainer reviewed; syzbot
   had a reproducer; mainline still has this exact check.
2. Fixes a real bug that affects users? PASS. Root can oops the kernel
   through the driver's bind interface. Stable rules list an oops as a
   qualifying bug. The trigger is privileged, and the bug is still real.
3. Important issue? PASS. Fatal oops / external abort, severity CRITICAL
   on that path.
4. Small and contained? PASS. +16 lines, one function, one file.
5. No new features or APIs? PASS. Probe refuses devices it cannot
   identify. No new sysfs, ioctl, or parameter.
6. Can apply to this tree? PASS. Same blob, same helpers, dependency
   `4f3075f629077` is already here.

**Step 9.3**
Record: Not a device-ID, quirk, DT, build, or documentation exception.
It qualifies as an oops fix.

**Step 9.4**
This tree has the unfixed probe. Force-binding `ata_generic` to a non-
IDE PCI device maps that device's BARs as an ATA taskfile and writes the
control register, which on the reported virtio-blk device is a fatal
abort. The fix returns `-ENODEV` before that write, leaves every static
ID-table and IDE-class probe alone, and drops onto this file without
edits. That is a stable backport.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message and from
  the upstream patch at `29b860262966`; syzbot Reported-by, Closes,
  Reviewed-by Damien Le Moal, Link to the lore message-id.
- [Phase 2] Diff is +16 in `ata_generic_init_one()`: forward declaration
  plus `pci_match_id()` / IDE-class `-ENODEV` guard. Local file has no
  such guard.
- [Phase 2] `pci_match_id()` walks only the static table
  (`drivers/pci/pci-driver.c`); `pci_match_device()` returns
  `pci_device_id_any` when `driver_override` matches and the table does
  not.
- [Phase 2] ID table in this tree ends with the Intel IDE-R entry and
  `PCI_DEVICE_CLASS(PCI_CLASS_STORAGE_IDE << 8, ...)`, then `{ 0, }`.
  `PCI_CLASS_STORAGE_IDE` is `0x0101`, `PCI_CLASS_STORAGE_SCSI` is
  `0x0100`. `pci_dev.class` is the 24-bit class.
- [Phase 3] `git blame` on `ata_generic_init_one()`: probe from 2006,
  class-match check from 2010, `id->driver_data` store from
  `4f3075f629077` (2026-07-28), present in this tree.
- [Phase 3] `git log --oneline -30 -- drivers/ata/ata_generic.c` shows
  no later fix. Upstream log of that file lists `29b860262966` as the
  tip, still the same check in master's `ata_generic.c`.
- [Phase 3] `git merge-base --is-ancestor 29b860262966 HEAD` exit 1.
  `git hash-object` of the local file is `18ea740ca5829…`, the committed
  diff's index.
- [Phase 3] `b4` lookup of `…-1-cassel@kernel.org` returned 404. Applied
  mail says `[1/1]`.
- [Phase 4] `b4 mbox` retrieved 7 messages. Damien Reviewed-by; Niklas
  applied it to libata for-7.4 on 2026-08-31. No NAK.
- [Phase 4] syzkaller dashboard: "Internal error in ata_sff_freeze", C
  repro, `prio:high`, fix commit `29b860262966`.
- [Phase 5] `ata_sff_freeze()` calls `ata_sff_set_devctl()` which
  `iowrite8`s `ctl_addr`. `ata_pci_sff_init_host()` sets `ctl_addr` from
  BAR1 `| ATA_PCI_CTL_OFS` (`2`) when both BARs are non-empty.
  `local_pci_probe()` calls `pci_drv->probe()`. `bind` is mode `0200`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Buggy probe is in this tree;
  patch preimage matches.
- [Phase 7] `MAINTAINERS` lists Damien Le Moal and Niklas Cassel for
  `drivers/ata/`. `CONFIG_ATA_GENERIC` help text says "If unsure, say
  N".
- [Phase 8] Failure mode taken from the commit's oops trace and matched
  to the local call chain. Trigger is root sysfs, not an unprivileged
  syscall.
- UNVERIFIED: Full syzbot C source and a stable@ mailing-list thread
  were not retrieved. Neither changes the code-level conclusion.

**YES**

 drivers/ata/ata_generic.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/ata/ata_generic.c b/drivers/ata/ata_generic.c
index 18ea740ca5829..2858aed4a648c 100644
--- a/drivers/ata/ata_generic.c
+++ b/drivers/ata/ata_generic.c
@@ -150,6 +150,9 @@ static int is_intel_ider(struct pci_dev *dev)
 	return 1;
 }
 
+/* Forward declaration for the pci_match_id() call in ata_generic_init_one() */
+static const struct pci_device_id ata_generic[];
+
 /**
  *	ata_generic_init_one		-	attach generic IDE
  *	@dev: PCI device found
@@ -172,6 +175,19 @@ static int ata_generic_init_one(struct pci_dev *dev, const struct pci_device_id
 	};
 	const struct ata_port_info *ppi[] = { &info, NULL };
 
+	/*
+	 * A device matched through driver_override or through an ID added
+	 * with new_id does not come from our ID table, so pci_match_device()
+	 * hands us a synthetic ID with no driver_data and none of the checks
+	 * below apply. Probing maps BAR0 and BAR1 as the ATA command and
+	 * control blocks and writes to the device control register, so only
+	 * continue for devices which report the IDE class or which we list
+	 * ourselves.
+	 */
+	if (!pci_match_id(ata_generic, dev) &&
+	    (dev->class >> 8) != PCI_CLASS_STORAGE_IDE)
+		return -ENODEV;
+
 	/* Don't use the generic entry unless instructed to do so */
 	if ((id->driver_data & ATA_GEN_CLASS_MATCH) && all_generic_ide == 0)
 		return -ENODEV;
-- 
2.53.0

