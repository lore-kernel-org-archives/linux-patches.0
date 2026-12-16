Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436757;
	b=sCvXnWzk4RemKz+BWsjzCRUaq8i4By9gPC+3he3mYYCTJy/XHQqGt6NgGSiEUZy69rW4
	 RwY9AmP5IjvUT0ASApW0D58T+c6dg8mp0v5cNGCLYanO6G7X09OEkcQfeY36MnD4DIN5f
	 uivO8UL7wgZbcc7Oujxd6BpClsD6jyNqi1vvg2Qfy1aeOmKBR6+sxbNMPPa9lVp0dFnzw
	 2d0teIAr+oR8VuK5WbIqnFf7jM6jMUg9Nyzqc+Ike4PUiq2aTy0Z9uBLWZcDpyA4nLkjX
	 5NIFmBZrRSSP5tPx76sl3oAaXz7tNShz8Qy+sP4Vmbt4vB5Pcfshn+Aayp1mE8Kxf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K0+V2uFk+sn5m2EUvK8PpIapxl3vdVjCSLeJcbh/5tg=;
	b=PM8tUT53rojRhgGrg0Ak6XZAcZwH2Vz4sFQ6Tl5hDxkUs/+Z6m/gTHRodmBNcMtQVmrK
	 uN7RHavaYlNzNjSHpT2TTVisX+9+VLXmKGJTMWVFmkE7kOq/Ud9MVKlYHnNc8/MYDOdzR
	 Yaw87HO5Kw8qfQgwPnpdAPq+IKgpWnj/coaiABbxERSUd1IyU2zB69atz35bY7W81jfyi
	 1ksRYZ7nPXegHDrCPKmxS4FYfRTo9XRH6NkqYp3UCKFaHIILmt2IOHDCWHwTCsKcnowRQ
	 2SLKhuTEscLVNjZh7WH1ypY8Y7Cq1I13NxpjM3+YfjJZg7AP7+1PH7wMm+LtG3aJlTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IbgvTFnC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1595B606A31D;
	Wed, 16 Dec 2026 15:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IbgvTFnC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A18B1F00936;
	Wed, 16 Dec 2026 15:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436756;
	bh=K0+V2uFk+sn5m2EUvK8PpIapxl3vdVjCSLeJcbh/5tg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IbgvTFnCClVTS003rND13fBzCaEiTGqLi4ftE7y0SdFdaq+yuXnUR26Ctp8pyTsBG
	 md3PMG8ZHXrtJed25RqEkYeEcBbdGd/gMGxOyWPvAV6RLp/RIVTut53Gz6MlYCkF6g
	 Qk3dUYpQHn2W/Gy36mGK+3P9N71ki8dJ4UvX8bk0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Waiman Long <longman@redhat.com>,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 020/986] cgroup/cpuset: Fix incorrect effective_cpus bug in update_cpumasks_hier()
Date: Wed, 16 Dec 2026 15:37:59 +0100
Message-ID: <20261216145329.922198702@linuxfoundation.org>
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

From: Waiman Long <longman@redhat.com>

commit d3873b45bea4cc99d135922cdc89841164f33855 upstream.

With the introduction of cpuset.cpus.exclusive, the computation of
effective_cpus differs depending on if a cpuset is a valid partition
root or not.

In update_cpumasks_hier(), effective_cpus is computed early
to check if the current subtree can be skipped. Later on
update_parent_effective_cpumask() may be called which can change the
partition state from valid to invalid or vice versa. If the partition
state changes, the previously computed effective_cpus may no longer be
valid. Fix that by recomputing effective_cpus again when that happens.

Also add a new test case into test_cpuset_prs.sh to verify this change.

Fixes: e2ffe502ba45 ("cgroup/cpuset: Add cpuset.cpus.exclusive for v2")
Signed-off-by: Waiman Long <longman@redhat.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ adapted to 6.18.y: enable cpuset in ancestor matrix cgroups ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/cpuset.c                            | 10 ++++++++--
 tools/testing/selftests/cgroup/test_cpuset_prs.sh |  3 +++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index f2dd28b8a122b..fcbcd5b449edc 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2486,10 +2486,16 @@ static void update_cpumasks_hier(struct cpuset *cs, struct tmpmasks *tmp,
 		if (update_parent) {
 			update_parent_effective_cpumask(cp, partcmd_update, NULL, tmp);
 			/*
-			 * The cpuset partition_root_state may become
-			 * invalid. Capture it.
+			 * Capture current partition_root_state as it may have
+			 * changed. Recompute effective cpumask if changed.
 			 */
 			new_prs = cp->partition_root_state;
+			if (new_prs != old_prs) {
+				if (new_prs > 0)
+					compute_partition_effective_cpumask(cp, tmp->new_cpus);
+				else
+					compute_effective_cpumask(tmp->new_cpus, cp, parent);
+			}
 		}
 
 		spin_lock_irq(&callback_lock);
diff --git a/tools/testing/selftests/cgroup/test_cpuset_prs.sh b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
index 3a0d7d69a7de8..1359683858c9e 100755
--- a/tools/testing/selftests/cgroup/test_cpuset_prs.sh
+++ b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
@@ -296,6 +296,9 @@ TEST_MATRIX=(
 	" C1-4:X2-4:S+ C2-4:X3-4:S+:P1 C3-4:X4:P2 \
 				   .      .      X5      .      .    0 A1:1-4|A2:2-4|A3:3-4 \
 								       A1:P0|A2:P-1|A3:P-2 ."
+	" C1-5:X3-5:S+:P2 C3-5:X4-5:S+:P2 C4-5:X5:P2 \
+				   .    X1-4     .       .      .    0 A1:1-3|A2:4|A3:4 \
+								       A1:P2|A2:P2|A3:P-2 1-4"
 	" C1-4:X2-4:S+ C1-4:X3-4:S+:P1 C3-4:X4:P2 \
 				   .      .      .      X1      .    0 A1:1-2|A2:3-4|A3:3-4 \
 								       A1:P0|A2:P1|A3:P-2 ."
-- 
2.53.0



