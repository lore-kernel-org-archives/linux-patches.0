Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873894;
	b=WmSlEZV+TXLfzaRKwh9y0O5/dVYs5AwoAon0TNDX4SLTimpZ3Z3MczddssEMi4K0noc+
	 sI4QQcBjalpCCkCgpoTToxmtDIy+TcFuuK4B2IdzGiegdzuW8RpZFyhnAZi22S4YxT6jB
	 wfFNs/EsEHGd5eUk5UXHyffN3HMM8RsMt56PAMyncMuJOzFCMgTZZGzhhpMug/KG8Pnka
	 Uyqh8m27yJ2bV70DwCtwSHg/wQ9CVqzJ7LHpGi4prmCcp/zY2cqYZXE6C+VZNv/ieuPNH
	 6G55IbShj0z1TVtqChaDFhenF6/gE+mHuHPn15TsZNoNcQ1zl929O3B47Ggnx/Lr/4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dX0cikQve1+Y52M+h8DSvxZgB5kR1wmOMSvly+wEwXY=;
	b=X9SOoaxZmJXj/e+PYUXUEzgwXVsuRi4IzPsJ0pGMLnWNxEFNxgpSBdZ5U9U2LyZ3844D
	 bErGSH2spVmPWxa++ufBLm4tsj4lQkZQ31hUfCg+FNI8J/qK/yK1E61By3jPJNnHN0UBN
	 7Trl65GmtVkwjyey6bY1mKfeFIruZ1aafjdZeYE0ZDoyhl5/GAotJyPC36hhX8le3m/sv
	 LeiqyfPQnE01ljH+eUPSupJrDW/xqC7fYEFBu7PKOLBZB5d0q1JAxgf8+jjgV8uXYVgx8
	 gkR0MDEUW21gBavsNOq5ScNDL0WEckuswfxEHP4EoEcYkK3RMaiQFfj2TXnzNxNmC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dS6SvLxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8097D60C857D;
	Mon, 21 Dec 2026 17:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dS6SvLxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10781F000DA;
	Mon, 21 Dec 2026 17:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873894;
	bh=dX0cikQve1+Y52M+h8DSvxZgB5kR1wmOMSvly+wEwXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dS6SvLxdZwP5YpmegqaP3XFD9N6IhjxS34WG5NCWUfxFA/NPXt4IiZqqRCaYjZ8Bn
	 uOuRVHXat3KbV5rCmWNTwID5jmaMCXwQZSstjdkfmDOIuU5K4h1cGGSdQCqd2lMD29
	 jykwjxT80ql9c91VWuavVSWqpGtQnH7SI678AxvhGFiimlfmHUA88R64OsGc4Z8tGA
	 0Z5jexOC0HjBmsS26XYOOu7WOqx6mzufJziNtw2//hW6AMDvjS+UxhyRzC5Pve5iV6
	 jNrzIL/jPrCn6u2Ud7LYtBAr6I9vQte2G91hTkf7MyuVz+o9EHyex+bILQPuWWq2HO
	 jC4/3gqbu83bw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sven Eckelmann <sven@narfation.org>,
	Sasha Levin <sashal@kernel.org>,
	mareklindner@neomailbox.ch,
	sw@simonwunderlich.de,
	a@unstable.cc,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	b.a.t.m.a.n@lists.open-mesh.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] batman-adv: tt: remove only the entry which was looked up from the hash
Date: Mon, 21 Dec 2026 11:54:52 -0500
Message-ID: <20261221171316.1184659-377-sashal@kernel.org>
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

From: Sven Eckelmann <sven@narfation.org>

[ Upstream commit bbfb0d2cf03538d3db0580849720bc5fe773d515 ]

batadv_hash_remove() searches a bucket with a compare callback and unlinks
the first matching entry. batadv_compare_tt() matches any entry for the
same MAC address and VLAN, not the object which was passed in, and the
callers in batadv_tt_local_remove() and batadv_tt_global_free() are not
serialized against the rest of the translation table in any way.

So when the looked up entry was already unlinked by another context and a
new entry for the same client was added in the meantime, these two
functions unlink that new entry instead.

Add batadv_compare_tt_entry(), which matches the very object which is
searched for, and use it for both removals. Nothing is unlinked when the
entry is gone already, batadv_hash_remove() then simply returns NULL and
only the reference of the calling context is dropped.

As a side effect the returned hlist_node can no longer belong to a
different object, so both functions can operate on the entry they were
given.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The whole-tree mainline search timed out with no data. A narrower lookup
of `net/batman-adv/translation-table.c` had already found the commit, so
the timeout does not change the result.

The buggy translation-table removal path is still present in this 7.3.6
tree, and the mainline fix applies cleanly. It stops a live client entry
from being unlinked when an older lookup races with a replacement.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [batman-adv: tt] [remove] [unlink only the
translation-table object that was looked up, instead of any entry with
the same MAC and VLAN]

**Step 1.2:** The message as given has one tag: `Signed-off-by: Sven
Eckelmann <sven@narfation.org>`. Sven Eckelmann is a batman-adv
maintainer (`MAINTAINERS`). There is no `Reported-by:`, `Tested-by:`,
`Reviewed-by:`, `Link:`, or `Cc: stable` in that text. The same change
in mainline is `bbfb0d2cf035` ("batman-adv: tt: remove only the entry
which was looked up from the hash", authored and committed 2026-08-30).
The out-of-tree batman-adv.git copy (`742a0e3573e5`) adds `Fixes:
af912d77181f ("batman-adv: protect tt_local_entry from concurrent delete
events")`. That standalone hash is this tree's `ef72706a0543`, which is
an ancestor of `HEAD`.

**Step 1.3:** Record: `batadv_hash_remove()` unlinks the first bucket
entry for which the compare callback returns true. `batadv_compare_tt()`
matches MAC plus VLAN, so a lookup that has already lost the race
unlinks a newer entry for the same client. Symptom: that newer entry
disappears from the local or global translation table. Root cause:
`batadv_tt_local_remove()` and `batadv_tt_global_free()` are not
serialized with the rest of the table between lookup and removal.

**Step 1.4:** Record: This is an explicit race fix. The subject is a
removal of the wrong object, and the body describes the interleaving.

## Phase 2: Diff analysis

**Step 2.1:** Record: `net/batman-adv/translation-table.c`, +26/−12. New
static helper `batadv_compare_tt_entry()`. Modified functions:
`batadv_tt_global_free()`, `batadv_tt_local_remove()`. Single-file,
surgical.

**Step 2.2:** Record:
- Compare helper: `batadv_compare_tt()` stays key-based (MAC and VLAN)
  for inserts and lookups. The new helper returns true only when `node
  == &tt->hash_entry`.
- `batadv_tt_global_free()`: removal uses the identity compare. On
  success it drops the hash reference on the object it was given. If
  that object is already gone, it returns without dropping another
  reference.
- `batadv_tt_local_remove()`: same identity removal for the immediate
  purge of a `BATADV_TT_CLIENT_NEW` entry. The lookup reference is still
  dropped on the `out` path.

**Step 2.3:** Record: Race / logic fix. Key compare during a non-atomic
lookup-then-remove unlinks a successor object. Identity compare makes
`batadv_hash_remove()` a no-op when the looked-up object is already
unlinked. `batadv_hash_add()` still uses `batadv_compare_tt()`, so
duplicate MAC/VLAN inserts stay rejected.

**Step 2.4:** Record: The change is obviously correct for this tree.
`hash_entry` is embedded in `struct batadv_tt_common_entry`
(`net/batman-adv/types.h`). The caller holds a kref, so the pointer is
stable. A successful remove still drops exactly the hash reference; the
caller's lookup reference is dropped by `batadv_tt_global_del()`,
`batadv_tt_local_add()`, and the `out` label of
`batadv_tt_local_remove()`. `batadv_tt_local_entry_put(NULL)` is already
safe. No new lock, so no new deadlock. `git apply --check` succeeds
(hunk offsets only).

## Phase 3: Git history

**Step 3.1:** Record: `git blame` places the key-based
`batadv_hash_remove()` calls in `f131a56880d1` (global, 2019-02-23) and
`3d65b9accab4` / `ef72706a0543` (local, 2019 and 2015).
`batadv_compare_tt()` has matched MAC and VLAN since 2011–2015. Both
2019 commits are ancestors of `HEAD`.

**Step 3.2:** Record: Those 2019 commits already describe this window.
`f131a56880d1` says `batadv_tt_global_free()` is not protected against
another modification between search and `batadv_hash_remove()`, so the
removed object may not be the needle, and putting the needle underflows
the refcount (`Reported-by: Martin Weinelt <martin@linuxlounge.net>`,
"refcount_t: underflow; use-after-free"). They fixed the underflow by
putting whichever object was actually unlinked. They left the key
compare in place, so the successor entry is still unlinked. This commit
closes that remaining hole.

**Step 3.3:** Record: Recent history of this file in 7.3.6 includes
later TT fixes (`326bea8dbc9d` and neighbors, dated 2026-11-17) stacked
on code that still has the 2019 remove path. `git log --grep` for this
subject and for `compare_tt_entry` under `net/batman-adv/` is empty.
Standalone fix; not a "patch X/Y" series. Mainline later refactors the
same functions (2026-08-30 extracts and 2026-09 lock-ordering cleanups).
Those refactors are not in this tree and are not prerequisites: the pre-
refactor functions here match the patch.

**Step 3.4:** Record: Sven Eckelmann is a listed batman-adv maintainer
and the author of the 2019 refcount fixes and of the TT fixes already in
this tree.

**Step 3.5:** Record: Depends only on `batadv_hash_remove()`,
`batadv_choose_tt()`, and the embedded `hash_entry`. All of those exist
here. `git merge-base --is-ancestor bbfb0d2cf035 HEAD` fails, so the fix
itself is absent.

## Phase 4: Mailing list and external research

**Step 4.1:** Record: `b4 dig` could not be used because `bbfb0d2cf035`
is not an object in this repository. lore.kernel.org returned an Anubis
challenge (403). The commit text was taken from mainline cgit and from
git.open-mesh.org. Mainline log order shows this change immediately
before unrelated TT refactors, not as a patch that was replaced by a
later revision.

**Step 4.2:** Record: Mainline committer is Sven Eckelmann.
`MAINTAINERS` lists Marek Lindner, Simon Wunderlich, Antonio Quartulli,
and Sven Eckelmann, with the list `b.a.t.m.a.n@lists.open-mesh.org`.
Reviewer mail on lore was not retrieved.

**Step 4.3:** Record: No new bug-report URL on this commit. The same
window was user-reported in 2019 as a refcount underflow
(`f131a56880d1`).

**Step 4.4:** Record: In mainline this commit stands alone. Follow-up
refactor commits are not required for the identity compare.

**Step 4.5:** Record: No stable-list discussion was retrieved. The
mainline message has no `Cc: stable` line. That absence is not treated
as a negative signal.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `batadv_compare_tt_entry()` added.
`batadv_tt_global_free()` and `batadv_tt_local_remove()` modified.

**Step 5.2:** Record:
- `batadv_tt_global_free()` is called from `batadv_tt_local_add()` (roam
  canceled) and from `batadv_tt_global_del()` (last originator gone, or
  client roamed to this node).
- `batadv_tt_local_add()` is the mesh transmit path (`batadv` xmit in
  `mesh-interface.c`), plus VLAN and MAC-address updates.
- `batadv_tt_global_del()` runs from `_batadv_tt_update_changes()`,
  which applies TT changes from OGMs and full-table responses.
- `batadv_tt_local_remove()` is also called from
  `batadv_tt_global_add()`, multicast listener retract, MAC address
  change, and VLAN teardown.

**Step 5.3:** Record: Removal takes the per-bucket `spin_lock_bh` inside
`batadv_hash_remove()` (`net/batman-adv/hash.h`) and then
`hlist_del_rcu()`. The lookup uses `rcu_read_lock()` plus
`kref_get_unless_zero()`. Release is `kfree_rcu()`. Concurrent unlinkers
that do not go through these two functions hold the same bucket lock
only for their own `hlist_del_rcu()`: `batadv_tt_global_purge()` from
the delayed `batadv_tt_purge` worker, `batadv_tt_global_del_orig()`, and
the table-free paths.

**Step 5.4:** Record: Reachable from ordinary mesh traffic and from the
periodic TT worker. No single lock is held from
`batadv_tt_global_hash_find()` / `batadv_tt_local_hash_find()` until
`batadv_hash_remove()`. `tt.commit_lock` covers commit of the changelog,
not these removals. After the looked-up object is unlinked,
`batadv_hash_add()` accepts a new object for that MAC and VLAN because
its compare no longer sees the old one. The stale
`batadv_hash_remove(batadv_compare_tt)` then unlinks that new object.

**Step 5.5:** Record: The only `batadv_hash_remove()` callers in
`translation-table.c` are these two. Other `batadv_compare_tt()` uses
are inserts, where key matching is the intended duplicate check. Bridge-
loop-avoidance has its own hash and is untouched.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION 7`,
`PATCHLEVEL 3`, `SUBLEVEL 6`). `batadv_compare_tt_entry()` is absent.
Both remove sites still pass `batadv_compare_tt`. The bug has been in
this lineage since the 2019 refcount fixes.

**Step 6.2:** Record: Clean apply. `git apply --check` succeeded; hunk 2
offset −3, hunk 3 offset +22. The functions still have the pre-refactor
shape this diff was written against.

**Step 6.3:** Record: No other commit in this tree's `net/batman-adv/`
history fixes this wrong-object unlink. The 2019 commits fixed only the
refcount side of the same race.

## Phase 7: Subsystem

**Step 7.1:** Record: `net/batman-adv/`, `CONFIG_BATMAN_ADV`. Important
for mesh users, peripheral for everyone else.

**Step 7.2:** Record: Active. This file has maintainer fixes through
2026-11-17 in this tree, and the same subsystem continued in mainline
after 7.3 branched.

## Phase 8: Impact and risk

**Step 8.1:** Record: Users of batman-adv meshes. The translation table
is the client forwarding database.

**Step 8.2:** Record: Normal mesh operation. A global entry is looked
up, then a purge or `batadv_tt_global_del_orig()` unlinks it, then a TT
add inserts a replacement, then `batadv_tt_global_free()` removes the
replacement. The local immediate-purge path does the same for
`BATADV_TT_CLIENT_NEW` entries while `batadv_tt_local_add()` runs from
transmit. The 2019 underflow report shows this window has been hit. It
is not an unprivileged privilege-escalation primitive; mesh peers and
local traffic exercise it as part of the protocol.

**Step 8.3:** Record: The successor entry is removed from the hash and
its hash reference is dropped. Lookups take a kref and free uses
`kfree_rcu()`, so this remaining bug is a lost forwarding entry rather
than another refcount underflow. Effect is client blackholing until a
later announcement or packet recreates the entry. Severity HIGH for that
mesh client, not a kernel oops.

**Step 8.4:** Record: Benefit is high for batman-adv users and zero
elsewhere. Risk is very low: one file, under 40 lines, pointer equality,
no API or lock-order change, already in mainline since 2026-08-30.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real race, previously seen as a refcount underflow,
still able to delete a live TT entry; tiny maintainer fix; present buggy
code; clean apply; in mainline. Against: optional mesh config;
consequence is lost connectivity rather than a panic; no `Cc: stable`
and no new reporter on this specific follow-up; lore review thread not
retrieved. Unresolved: the lore thread itself.

**Step 9.2:**
1. Obviously correct and tested? PASS. Pointer identity is locally
   verifiable; the change has been in mainline since 2026-08-30.
2. Fixes a real bug that affects users? PASS. Wrong TT entry removed
   during roaming, OGM updates, and the purge worker.
3. Important issue? PASS. Lost mesh forwarding entry ("oh, that's not
   good"), same window as a reported refcount underflow. Severity HIGH
   for affected clients.
4. Small and contained? PASS. +26/−12, one file.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. `git apply --check` succeeded on
   v7.3.6.

**Step 9.3:** Record: No device-id, quirk, devicetree, build, or
documentation exception. It qualifies as a bug fix.

**Step 9.4:** Backport it to this tree. The 2019 fixes stopped the
refcount underflow and left the key compare, so a stale removal still
deletes the client that replaced the looked-up entry. This tree still
has that code, and the mainline fix drops only the object the caller
actually holds.

Verification:
- [Phase 1] Parsed the given message: subsystem `batman-adv: tt`, action
  `remove`, only `Signed-off-by: Sven Eckelmann`. No `Reported-by`,
  `Fixes:`, or `Cc: stable` in that text.
- [Phase 1] Mainline cgit `bbfb0d2cf03538d3db0580849720bc5fe773d515`
  matches this diff, including index `88aeefa97db6e..66456a2d45e26`,
  dated 2026-08-30. Found via the file-scoped log of `translation-
  table.c`, not the timed-out whole-tree search.
- [Phase 1] open-mesh `742a0e3573e53034b39491bea416fec22afd4e90` is the
  same change plus `Fixes: af912d77181f`.
- [Phase 2] Read `batadv_compare_tt()`, `batadv_tt_global_free()`,
  `batadv_tt_local_remove()`, and `batadv_hash_remove()` in this tree.
  Key compare unlinks the first MAC+VLAN match under the bucket lock.
- [Phase 2] `struct batadv_tt_common_entry` embeds `hash_entry`
  (`types.h`). Release paths use `kfree_rcu()`.
- [Phase 2] `git apply --check` succeeded on the current file.
- [Phase 3] `git blame` on the remove sites: `f131a56880d1`,
  `3d65b9accab4`, `ef72706a0543`. `git merge-base --is-ancestor`
  confirms both 2019 commits and `ef72706a0543` are in `HEAD`.
  `bbfb0d2cf035` is not.
- [Phase 3] `git show -s f131a56880d1` and `3d65b9accab4`: user-reported
  refcount underflow when the removed object is not the needle.
  `Reported-by: Martin Weinelt`.
- [Phase 3] `git log --oneline -30 -- net/batman-adv/translation-
  table.c` and `git log --grep` for this subject: fix not present.
  Author's recent commits are other TT fixes by Sven Eckelmann.
- [Phase 4] lore fetch blocked by Anubis. `b4 dig` not run: commit
  object is not local. Commit text verified via kernel.org and open-mesh
  cgit. Mainline file history lists this commit before later refactors
  that are absent here.
- [Phase 4] Whole-repository mainline subject search timed out after 30
  seconds with 0 bytes. The file-scoped log succeeded and is the source
  used above.
- [Phase 5] Callers: `batadv_tt_local_add` from mesh xmit;
  `batadv_tt_global_del` from `_batadv_tt_update_changes`;
  `batadv_tt_local_remove` from global add, multicast retract, MAC
  change, VLAN destroy. Purge worker calls `batadv_tt_global_purge`,
  which `hlist_del_rcu`s under the bucket lock.
- [Phase 5] No `commit_lock` or bucket lock held across lookup and
  `batadv_hash_remove()` in these two functions.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `batadv_compare_tt_entry`
  grep: no matches. Blob `HEAD:net/batman-adv/translation-table.c` is
  `ed8dcb8a66b1`, different from the patch's preimage, but the hunks
  still apply.
- [Phase 7] `MAINTAINERS` batman-adv entry lists Sven Eckelmann.
- [Phase 8] Failure mode verified as unlink plus `batadv_tt_*_entry_put`
  of the matched object. After 2019 that put matches the unlinked
  object, so the leftover bug is deletion of the replacement client.
- UNVERIFIED: lore review comments, `Tested-by`, and any stable-list
  discussion. Those gaps do not change the code-level result.

**YES**

 net/batman-adv/translation-table.c | 38 ++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index ed8dcb8a66b13..2fd4b7702a999 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -95,6 +95,26 @@ static bool batadv_compare_tt(const struct hlist_node *node, const void *data2)
 	return (tt1->vid == tt2->vid) && batadv_compare_eth(data1, data2);
 }
 
+/**
+ * batadv_compare_tt_entry() - check if a hash node is a specific TT entry
+ * @node: the list element pointer of the TT entry stored in the bucket
+ * @data2: pointer to the tt_common_entry which is looked for
+ *
+ * Unlike batadv_compare_tt(), this only matches the very object which is
+ * passed as @data2 and not just any entry for the same TT client. It is meant
+ * for batadv_hash_remove() callers which must not unlink an entry they did not
+ * look up themselves.
+ *
+ * Return: true if @node belongs to @data2, false otherwise
+ */
+static bool batadv_compare_tt_entry(const struct hlist_node *node,
+				    const void *data2)
+{
+	const struct batadv_tt_common_entry *tt = data2;
+
+	return node == &tt->hash_entry;
+}
+
 /**
  * batadv_choose_tt() - return the index of the tt entry in the hash table
  * @data: pointer to the tt_common_entry object to map
@@ -572,7 +592,6 @@ static void batadv_tt_global_free(struct batadv_priv *bat_priv,
 				  struct batadv_tt_global_entry *tt_global,
 				  const char *message)
 {
-	struct batadv_tt_global_entry *tt_removed_entry;
 	struct hlist_node *tt_removed_node;
 
 	batadv_dbg(BATADV_DBG_TT, bat_priv,
@@ -580,18 +599,16 @@ static void batadv_tt_global_free(struct batadv_priv *bat_priv,
 		   tt_global->common.addr,
 		   batadv_print_vid(tt_global->common.vid), message);
 
+	/* remove exactly this object when still present in hash */
 	tt_removed_node = batadv_hash_remove(bat_priv->tt.global_hash,
-					     batadv_compare_tt,
+					     batadv_compare_tt_entry,
 					     batadv_choose_tt,
 					     &tt_global->common);
 	if (!tt_removed_node)
 		return;
 
 	/* drop reference of remove hash entry */
-	tt_removed_entry = hlist_entry(tt_removed_node,
-				       struct batadv_tt_global_entry,
-				       common.hash_entry);
-	batadv_tt_global_entry_put(tt_removed_entry);
+	batadv_tt_global_entry_put(tt_global);
 }
 
 /**
@@ -1314,7 +1331,6 @@ u16 batadv_tt_local_remove(struct batadv_priv *bat_priv, const u8 *addr,
 			   unsigned short vid, const char *message,
 			   bool roaming)
 {
-	struct batadv_tt_local_entry *tt_removed_entry;
 	struct batadv_tt_local_entry *tt_local_entry;
 	struct hlist_node *tt_removed_node;
 	u16 curr_flags = BATADV_NO_FLAGS;
@@ -1347,18 +1363,16 @@ u16 batadv_tt_local_remove(struct batadv_priv *bat_priv, const u8 *addr,
 	 */
 	batadv_tt_local_event(bat_priv, tt_local_entry, BATADV_TT_CLIENT_DEL);
 
+	/* remove exactly this object when still present in hash */
 	tt_removed_node = batadv_hash_remove(bat_priv->tt.local_hash,
-					     batadv_compare_tt,
+					     batadv_compare_tt_entry,
 					     batadv_choose_tt,
 					     &tt_local_entry->common);
 	if (!tt_removed_node)
 		goto out;
 
 	/* drop reference of remove hash entry */
-	tt_removed_entry = hlist_entry(tt_removed_node,
-				       struct batadv_tt_local_entry,
-				       common.hash_entry);
-	batadv_tt_local_entry_put(tt_removed_entry);
+	batadv_tt_local_entry_put(tt_local_entry);
 
 out:
 	batadv_tt_local_entry_put(tt_local_entry);
-- 
2.53.0

