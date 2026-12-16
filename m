Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440226;
	b=h9cci6zrk4bqIvkSy/as9Q9jAK9vUx6Opursxng9PYBtxjIi573bop714wADDXq/yCb3
	 JcWjxpynyeODSCN/YvxmjqBuQB1jEy8tUa39S+LpLtWCgcmgOEt9hh7kL4+g147CZ+p8F
	 HUGV8uCDtq1l/VcAr3RIYAFUWGQTY6UWbJzjc6LJTpEXEJU58jc2iFyi4LwHORVxUPauV
	 7DcGZDKS6LDESw/p9VHwZbXnv2XxOJIDxrtYMFQ5gs00EsFDw6Ud1qTfvPxerQof09I+l
	 9438a8g4PpW1HGHxp89e6lz38w4o3O4PoRC3/DLoE9ILxUDeppUpztJn59dTqyk1+LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qv66TKIx/066urbmMqMZJ+LLSVTuUAtoLvLaEAjpf/w=;
	b=jgus82nYh85pP4npp8yKhYFiIM2sJEM7QVmLRfpCklKCrWVZBORWfDWRY6ypQ5LZkHx0
	 GVheHq37iETF4oX4lTyRILclwUKlCt1weR3qxF7qHwjuAjGJT2pOL9rUb3CrioWuXw5P9
	 B9tVbgD+JkLNANWwg21EWSuaAGZnPsliXWEPW9Wr2fTowQR2UxJ3CDbrcufVC/7Sh+Aph
	 o9cp46csCDptmXYZGYetXn1oYXhUiTps4ZFTH7G4hHiibIYXw4UatrBKFNYY5zpxUCQ1b
	 2i+0ZDngbw1k6FLDcvmJs7XWFhh3VyJJLUV3mOK2PvSjahZhbE1JmhV7/LDyEMG+aNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQEfdZKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C432E60A260A;
	Wed, 16 Dec 2026 16:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQEfdZKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6A71F01573;
	Wed, 16 Dec 2026 16:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440226;
	bh=Qv66TKIx/066urbmMqMZJ+LLSVTuUAtoLvLaEAjpf/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OQEfdZKDjzlRcucnOw7VIKc82xzPPHFu996d8PZjouGY1iUd3kqpH4UbiOolnrJR+
	 N03f3iuklsP/97EvAWnc2dLxtxw5R5o1AcoXgRzLYhJ2b4CFUzra2IvpuJofuGt1Sn
	 OoewGZ82Po0WlUTQvRokqclL0u9icYXFmOe9AB5I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 978/986] kprobes: Disarm disabled optprobe on forced unoptimization
Date: Wed, 16 Dec 2026 15:53:57 +0100
Message-ID: <20261216145352.441213449@linuxfoundation.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

[ Upstream commit 0be7a931c5e41dcfdaf297f5cd34def2696b0a7e ]

A disabled optimized probe can be freed with its int3 still in the
text.  It waits on the unoptimizing list for the optimizer to remove its
jump.  If another probe is armed on one of the bytes that jump replaced,
unoptimize_kprobe() forces the unoptimization and moves the disabled
probe straight to a cooling list without removing its int3:

  Task A (tracefs)                       Task B (optimizer)
  disable k1
    /* k1 queued to unoptimize */
                                         /* still on an earlier batch */
  enable k2 on a byte k1's jump replaced
    unoptimize_kprobe(k1, true)
      /* int3 back, k1 on a cooling list */
  remove k1
    /* k1 freed, int3 left in the text */

The next call into the function then oopses:

  [    9.924313] Oops: int3: 0000 [#1] SMP KASAN NOPTI
  [    9.925627] CPU: 0 UID: 0 PID: 68 Comm: kprobeopt Tainted: G        W            7.3.0-17087-gd865f2677c44 #1 PREEMPT
  [    9.930933] RIP: 0010:__do_sys_sysinfo+0x8/0xe0
  ...
  [    9.949348] Call Trace:
  [    9.949890]  <TASK>
  [    9.950404]  do_syscall_64+0xfb/0x590
  [    9.952027]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  ...
  [    9.966436]  </TASK>
  ...
  [    9.968009] Kernel panic - not syncing: Fatal exception in interrupt

Disarm a disabled probe on that path before it goes to the freeing or
cooling list, like do_unoptimize_kprobes() does.  With the fix, the int3
is gone by the time the probe is freed.

This bug was identified and confirmed with the help of a deterministic
hypervisor currently under development.  The C reproducer below however
hits it within about 10s.

Link: https://lore.kernel.org/all/20261105-kprobes-optprobe-state-v2-1-7a2f5290baa0@columbia.edu/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
Depends on <20261216031402.1749891-1-sashal@kernel.org>

 kernel/kprobes.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1016,9 +1016,10 @@ static void unoptimize_kprobe(struct kpr
 				 * for cooling down (or freeing if unused).
 				 */
 				force_unoptimize_kprobe(op);
+				/* Disarm probes if marked disabled and not gone */
+				if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+					arch_disarm_kprobe(&op->kp);
 				if (kprobe_unused(&op->kp)) {
-					if (!kprobe_gone(&op->kp))
-						arch_disarm_kprobe(&op->kp);
 					hlist_del_init_rcu(&op->kp.hlist);
 					list_move(&op->list, &cur->freeing_list);
 				} else {


