Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444453;
	b=gi7b0LrJw77TrkvGWLV3DdMdH5D1GMXu0qpMQv2SS9CYXY6scyH864tdWs9TWoOLnnO1
	 voFRqE1AF4kgUJQ9kx7CUNr+McpvXs8IsxPljhCTfS9+HtmIgUbsJjqYAjaPnsgzbEwv2
	 V1h9LXtIalaGT3UI+W1d+P++zE+Jfzh/DSmjzdpCUvDDmA/K4fu9iHYrHInS7h0LN8Csa
	 u5NMthUb4HVnL14KsAXUMmLREkTBUrdl7wOjlLsoHXwxIfaWDJCWTRTmUf4TQSuBdk7KS
	 p3NbIUMC49xbtWtWjjNbXsLPXv+X/TVNmRL4F5JVpcWi9bTh2QymrB+AWrVCKhWwyzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0N66xmMk+ImnvRQt2IPNhj/S3DeJwAANazGN0D6u0/g=;
	b=4xG+VFfBTcPcJ0Vg7XUKaP0kuHkAiQWdEQs8+p/5j1LKDZxiiG35x0OvxgNOUIJvmH4m
	 FsaOvBvOAU1WoJeQu0SjlkHxCV5CqrGbkGbBBo3oJU4WRemvjyDXHhLqlEAJzaFvl0a2w
	 yAGdHoH0KKEKgJ1Uyfdo9FDV/D7l62mOT0zg70wop8/HsNlydZg+bRVl6thoXzSmgmoSt
	 YCbqQELjFdGV411hjtqFVg5qFeg9eZGd2atpZJJWS06fMyniA0yWIFPL6DbSdtYPeTF3g
	 /oisR/U+MAhjJBq9ijgPj3ny6o0cE/6lV571PNEQ85Gm1LyJcS2EvqtdqJIL2OewVig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0jNTbXkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954FC606A697;
	Wed, 16 Dec 2026 18:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0jNTbXkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E282E1F00936;
	Wed, 16 Dec 2026 18:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444453;
	bh=0N66xmMk+ImnvRQt2IPNhj/S3DeJwAANazGN0D6u0/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0jNTbXkPKwADnKVzpQ+stM6XRgvhQ95bGOOsQtUjhjMDYmQNswbP4cYyrQR1cGkV1
	 5aa7+8l8jFC1Adh58NuJ/1tK8PFE10zuX1fTufxB4rpNFMgJ4eQDtdH6lk5X3QpQFp
	 2NP2xQFFoUB8M2WBa/tA6r3YIAfDTnGSCFuQiW3U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 113/540] cgroup/freezer: test the freeze trap bit under siglock
Date: Wed, 16 Dec 2026 15:46:10 +0100
Message-ID: <20261216145249.160026640@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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



