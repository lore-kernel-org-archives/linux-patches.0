Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440663;
	b=bY5C0pCfkVieCzv8qzVZ/kwnDdTZLT44ADljlFA1C1djQIeV5oHht6JScwZWBBIiVOPJ
	 Is/Zq61cDsbQqodlMS+pVjAfHwVJkaV+z2O+cEpDnrvK8B0aJgbKGyWS8y9C12CdOwLzh
	 NOJ8AXkfrBrYf9uXjbdcl3dbbQPPUaTmDCLppQNfnDjg+JyMrAn/eSxKjn8Z4VyvEWlgX
	 uMtWBjrsnhjolM5ClMCvjNeVMXpbFO0Kn1tH7dBy4VE6KEXoAS5sbUWhi5VvqSLnXFlfs
	 wIqL/+xBIbYHIxJrl/BfuHV9Knnb98SsMgZ8qKwrHv6JhqW3JuUcJZf3kL7DP+Xgcsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+k+cIlIu9hlkKFBURV1SOGgqS9N5RQ/oyuV/iE13uXQ=;
	b=oTsNy6I2mV+7bqHPSnVuHxfSD90sOUrev4UWf0PKSuelaZvEt8++M37IbMf0btAcYLPj
	 5ZuplIaoeUDzG6xqShsVQnAOQbzZjv6UtFXx8q9LTSq0oqY+JzU7LxioYBvZguVu8Xi7L
	 gnTVoxqvbfGvDYvPNHQvfratURscF+W54SIX90Kusx7GvpHuHFhiDWlqnjYCGHNFy/HyW
	 7m8byj7Or/EpOc1QCHxbHLKMk7AxXpURneBNkg/JKOWhP6+dMCjG0eLsS/7AHNrRJziTs
	 xzFiLoTC6Jr4GfizPoez+SsEHDzeiGgjWT0h4DPW9c9opVavffDZANGVshWIXxaR6Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yk5dxnnE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F41606A31D;
	Wed, 16 Dec 2026 17:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yk5dxnnE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167411F01565;
	Wed, 16 Dec 2026 17:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440663;
	bh=+k+cIlIu9hlkKFBURV1SOGgqS9N5RQ/oyuV/iE13uXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yk5dxnnE3W2HnqupWieH8aIClOnchdWnUbFNuJMBwoPw1kj2yE6ESv9rqzyiHvdGJ
	 wnzjiCy04A9kD8y8CSkKS9eqmXxVoI/4w0E1o9otkDCFk8XVQ7PTvnQgn6Rk1JvdMb
	 7OOxBU1unrSCBBsf7nvp00paosCCVx1a/hUvkpsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 150/747] cgroup/freezer: test the freeze trap bit under siglock
Date: Wed, 16 Dec 2026 15:43:40 +0100
Message-ID: <20261216145309.716164215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 1af3dc8e128d80d1c537ffebe31f8ad3051e61fe ]

When a task leaves the frozen state while its cgroup is still freezing,
for example a vfork parent, cgroup_leave_frozen() sets JOBCTL_TRAP_FREEZE
and TIF_SIGPENDING so that the task traps again. It tests
JOBCTL_TRAP_FREEZE without siglock.

cgroup_freeze_task() sets that bit and then TIF_SIGPENDING, both under
siglock. If the task sees only the first store, it can return to user
space while it is counted as frozen, until the wakeup kick arrives. Take
siglock before the test. The window is a few instructions wide, and this
was not reproduced.

Fixes: cb2c4cd87874 ("cgroup: prevent spurious transition into non-frozen state")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/freezer.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 617861a547935..22e193cd1e7c0 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -139,10 +139,17 @@ void cgroup_leave_frozen(bool always_leave)
 		cgroup_update_frozen(cgrp);
 		WARN_ON_ONCE(!current->frozen);
 		current->frozen = false;
-	} else if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+	} else {
+		/*
+		 * Test the trap bit under siglock: cgroup_freeze_task() sets it
+		 * before signal_wake_up() sets TIF_SIGPENDING, and a vfork
+		 * parent returns to user space right after this.
+		 */
 		spin_lock(&current->sighand->siglock);
-		current->jobctl |= JOBCTL_TRAP_FREEZE;
-		set_thread_flag(TIF_SIGPENDING);
+		if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+			current->jobctl |= JOBCTL_TRAP_FREEZE;
+			set_thread_flag(TIF_SIGPENDING);
+		}
 		spin_unlock(&current->sighand->siglock);
 	}
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.0



