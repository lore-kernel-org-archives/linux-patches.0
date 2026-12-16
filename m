Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439356;
	b=BN2EufXvv6+u58AzFk8BdOYtv1leMyiatK4+dQkUbjt4vzJayP+zzHuXmNkfr9Ilv7jz
	 +2aerJG5oGd+j08grXypUQ2Ww1rrmgXByobQ9SfLotOAzQfIJikOxA+3ogugdtLrQaQET
	 kcIciGHIDiqdsbnfNMJJ23fEkdpajZOTQQ3WGhk/sG2LEgTb8jlPH+Mx3s7kjxKIwt+Kr
	 OmYKXfbITTHDvgof6gtDYT5FIUxFHFalmE6jK+cFoVDLwfxBO9tUbCUw11pXQi01rpIim
	 Kfah441318FDoc12KoQe690rx7d+X1mKGCej0uPx1AA44b6Th3zDB9GiDmkHAaRPIKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SSXzu5KevCOQ7ILNkJAvHgfJUZ44GXD/WUb3hhH+YaA=;
	b=jZJznMTqowpkk6/adZnohCDj39ptoXXzNxkNF8DObRmxpbwuH4ttHNA3qQgCscrYFcaw
	 np7SeNMJhYhvEJAzimBPYgziOJJiMfdpjQpzQAJmBcUKSVYeCr/XcoxG6/6n1zyeBYY6J
	 9WUyQsa78oEq2Jc0BpyuwqgP6HbQ97JiYlvhDMpLBMahANarTL5x7eyQwUteYPOiz1Kcr
	 hSomxYfySF/e2QUvB4yDycrbeg5J+FrXsm8rOwGtU3L+9yTHQHjkRzl4s3sCy44UjzwDF
	 swvTuCtR/DHPe7fU5D53v9JnVUYhQbubHZMqZozl++THtj5pY8S+YUC9hIozWEBNLIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KqhkCxQs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB508606A320;
	Wed, 16 Dec 2026 16:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KqhkCxQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082CF1F01565;
	Wed, 16 Dec 2026 16:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439356;
	bh=SSXzu5KevCOQ7ILNkJAvHgfJUZ44GXD/WUb3hhH+YaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KqhkCxQsVWeF7eFyjHE7D1gzH81phUr8gW4liYqNIuxwHifEShuvC8ds6IK+J3qbL
	 3z43FKfnzYCQl8St1zxvufcfUUh6sI1UQ2u5tSmr0x5A/X+gEqBx5Yg2+O/AEZ0gYa
	 KCpA8InVxiYuedSKh1XL9uhsw0kXMCmfhttJZuOo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 6.18 667/986] cgroup/freezer: check own tasks and descendants for the frozen state
Date: Wed, 16 Dec 2026 15:48:46 +0100
Message-ID: <20261216145344.893936033@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shakeel Butt <shakeel.butt@linux.dev>

commit 4e381a1ef59ed36fbfcbb2061bad057a3b496d92 upstream.

A cgroup with its own tasks and child cgroups can report frozen=1 while
part of its subtree still runs. cgroup2 allows this layout in threaded
cgroups, and in domain cgroups that don't enable a domain controller for
their children.

cgroup_update_frozen() only looks at the cgroup's own tasks, and
cgroup_propagate_frozen() only looks at its descendants. So a parent can
become frozen when only one of the two is frozen. The wrong state can also
stay after a thaw: cgroup_do_freeze() skips the update while a descendant
is unfrozen, and a stopped task is not woken to fix it.

Use one test everywhere: CGRP_FREEZE is set, all own tasks are frozen and
all descendants are frozen. Merge cgroup_propagate_frozen() into
cgroup_update_frozen() and always call it from cgroup_do_freeze().

Reproduced in a VM with a task stuck in D state, writing to an fsfreeze'd
filesystem. With the stuck task in the child or in the parent, the parent
reported frozen=1. With a stopped task moved into the parent, the parent
still reported frozen=1 after the thaw. With this patch it reports
frozen=0 in all three cases.

Fixes: 76f969e8948d ("cgroup: cgroup v2 freezer")
Cc: stable@vger.kernel.org # v5.2+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/cgroup/freezer.c |   63 ++++++++++++++++++------------------------------
 1 file changed, 24 insertions(+), 39 deletions(-)

--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -31,53 +31,39 @@ static bool cgroup_update_frozen_flag(st
 }
 
 /*
- * Propagate the cgroup frozen state upwards by the cgroup tree.
+ * A cgroup is frozen when it has to be frozen (CGRP_FREEZE bit set), all of
+ * its own tasks are frozen and/or stopped, and all of its descendants are
+ * frozen.  A non-leaf cgroup can have tasks of its own: threaded cgroups always
+ * can, and domain cgroups can while no domain controller is enabled in their
+ * subtree_control.
  */
-static void cgroup_propagate_frozen(struct cgroup *cgrp, bool frozen)
+static bool cgroup_frozen_state(struct cgroup *cgrp)
 {
-	int desc = 1;
-
-	/*
-	 * If the new state is frozen, some freezing ancestor cgroups may change
-	 * their state too, depending on if all their descendants are frozen.
-	 *
-	 * Otherwise, all ancestor cgroups are forced into the non-frozen state.
-	 */
-	while ((cgrp = cgroup_parent(cgrp))) {
-		if (frozen) {
-			cgrp->freezer.nr_frozen_descendants += desc;
-			if (!test_bit(CGRP_FREEZE, &cgrp->flags) ||
-			    (cgrp->freezer.nr_frozen_descendants !=
-			    cgrp->nr_descendants))
-				continue;
-		} else {
-			cgrp->freezer.nr_frozen_descendants -= desc;
-		}
-
-		if (cgroup_update_frozen_flag(cgrp, frozen))
-			desc++;
-	}
+	/* __cgroup_task_count() walks the css_sets, test it last */
+	return test_bit(CGRP_FREEZE, &cgrp->flags) &&
+	       cgrp->freezer.nr_frozen_descendants == cgrp->nr_descendants &&
+	       cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
 }
 
 /*
- * Revisit the cgroup frozen state.
- * Checks if the cgroup is really frozen and perform all state transitions.
+ * Revisit the frozen state of @cgrp and propagate a change to the ancestors.
+ * delta counts the cgroups below the one being looked at whose frozen state
+ * changed in this update, negative if they were unfrozen.
  */
 void cgroup_update_frozen(struct cgroup *cgrp)
 {
-	bool frozen;
+	int delta = 0;
 
-	/*
-	 * If the cgroup has to be frozen (CGRP_FREEZE bit set),
-	 * and all tasks are frozen and/or stopped, let's consider
-	 * the cgroup frozen. Otherwise it's not frozen.
-	 */
-	frozen = test_bit(CGRP_FREEZE, &cgrp->flags) &&
-		cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
+	lockdep_assert_held(&css_set_lock);
+
+	do {
+		bool frozen;
 
-	/* If flags is updated, update the state of ancestor cgroups. */
-	if (cgroup_update_frozen_flag(cgrp, frozen))
-		cgroup_propagate_frozen(cgrp, frozen);
+		cgrp->freezer.nr_frozen_descendants += delta;
+		frozen = cgroup_frozen_state(cgrp);
+		if (cgroup_update_frozen_flag(cgrp, frozen))
+			delta += frozen ? 1 : -1;
+	} while (delta && (cgrp = cgroup_parent(cgrp)));
 }
 
 /*
@@ -220,8 +206,7 @@ static void cgroup_do_freeze(struct cgro
 	 * and cgroups which descendants are already in the desired state.
 	 */
 	spin_lock_irq(&css_set_lock);
-	if (cgrp->nr_descendants == cgrp->freezer.nr_frozen_descendants)
-		cgroup_update_frozen(cgrp);
+	cgroup_update_frozen(cgrp);
 	spin_unlock_irq(&css_set_lock);
 }
 


