Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912353;
	b=yw0H1VGX44uPy+9A2FG1TXwjzEc1IpnLAW2XKGQZA+zaoIeegVkSE4ze0LJKp2+kNYfY
	 AIlfy6JqzcWTQtpF1waOMfSEzE0I/kQIaq9jxh2q+oU4soxq+hKTEY7A44x4neM5ApHpO
	 p8LhFPN1DycE0SoFfLIg/7fJWTKuqZISoCTemRTmVtPdlWQSstE/Uskex1rrR757HQjDx
	 5y5+ieaMD2Ct53sUMpQKkRRD7HAD5jiZ7zgbtwsWqu51c7ku/GdR1eARt1gg4IID2iOP7
	 woniX3cKOcekwImOF/Jvn53wj7vK3PUT6Zy46B+mH1g/icVnTLuYTmk0cKUH1hMaJjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JpM7ZWjQuQ/mrHN2vxRwQwZTHYabd4+9E8fnKvPLFf4=;
	b=47fZirH/8x6SjR8WE5E864JJ1CqzZRtKcYGuhOObESZ7lt01X0qVq0ZNiOtEpxNU+PKb
	 NFzTd3iFxMdoI3pw7N+hmPVPKp9TuozJJfsQAsWQwKh8IiAWt02ByuIcraOARcUOYDpO1
	 LvVELAUddHcm71HEwpWzbtXGkB6iLIBiBZckzksDKduQeGglF/Ie75vK72fZQx40ld9L4
	 32m78xCvvRSFdenfTNusWPlrAguSUlnmCtHGpv1kjP3SH8h6C3yx0FDyQ6XMWL22fgjPk
	 6GGi2icSUpjcliKfuGlnJWTuxdwxDR41c+QFuFza4ss0uiwLq8ldh5KXuVrNMDgkvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wJ8/AnHY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FD0606A31D;
	Thu, 10 Dec 2026 14:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wJ8/AnHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1157B1F00936;
	Thu, 10 Dec 2026 14:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912353;
	bh=JpM7ZWjQuQ/mrHN2vxRwQwZTHYabd4+9E8fnKvPLFf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wJ8/AnHYFLAPGAwcTVK/tzQBFCb4ylwsn4RkOGNXcVKvG3K6eUO6joObOvw82kZvK
	 d+iXjGAKBIaWMcFRrG/JejRn5BxWJ/SXYMGWLJ1HKmEqtev19L6YS4sWXVEwpONIwV
	 qkAgbOZOdpfILp5kDAdmQM9MGZJ0o9pvkts8pPtw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Mani Tofigh <mt4022@columbia.edu>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 285/588] net: dont leave napi->timer queued when deleting a napi
Date: Thu, 10 Dec 2026 14:35:57 +0100
Message-ID: <20261210134039.397434090@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

[ Upstream commit c1c39137dcc3134010566ff29a81c93124efa539 ]

A napi can be freed with its timer still queued.  napi_disable()
cancels napi->timer, but napi_complete_done(), busy_poll_stop() and
napi_suspend_irqs() start it without owning the napi and can do so
right after the cancel.  netif_napi_del() only waits for that start to
finish:

  Task A (epoll_wait)                  Task B (queue reset)
  napi_suspend_irqs()
    rcu_read_lock()
    napi = napi_by_id(id)
                                       napi_disable_locked(napi)
                                         hrtimer_cancel(&napi->timer)
                                         napi_hash_del(napi)
                                       netif_napi_del_locked(napi)
                                         synchronize_net()
                                         /* waits for Task A */
    hrtimer_start(&napi->timer)
    rcu_read_unlock()
                                       kfree(rq)
                                         /* timer still queued */

With netdevsim and debug objects:

  [    3.073483] ODEBUG: free active (active state 0) object: 000000001504358f object type: hrtimer hint: napi_watchdog+0x0/0xa0
  [    3.073515] WARNING: lib/debugobjects.c:629 at debug_print_object+0x1a4/0x3b0, CPU#0: napitimer/66
  [    3.079603] CPU: 0 UID: 0 PID: 66 Comm: napitimer Tainted: G        W            7.3.0-17087-gd865f2677c44 #1 PREEMPT
  [    3.084822] RIP: 0010:debug_print_object+0x1ae/0x3b0
  ...
  [    3.103822] Call Trace:
  [    3.104408]  <TASK>
  [    3.105933]  debug_check_no_obj_freed+0x496/0x5f0
  [    3.109988]  kfree+0x33a/0x510
  [    3.110715]  netdev_rx_queue_reconfig+0x357/0x580
  [    3.111780]  netdev_rx_queue_restart+0x8f/0xc0
  [    3.113924]  nsim_qreset_write+0x24d/0x350
  [    3.117832]  full_proxy_write+0x109/0x1d0
  [    3.118741]  vfs_write+0x1e3/0x1250
  [    3.124758]  __x64_sys_pwrite64+0x18c/0x250
  [    3.129645]  do_syscall_64+0xfb/0x590
  [    3.131385]  entry_SYSCALL_64_after_hwframe+0x77/0x7f

Without debug objects, napi_watchdog() later runs on freed memory.

Cancel the timer in __netif_napi_del_locked() right after clearing
NAPI_STATE_LISTED, and start it in the three callers through a helper
that cancels it again if LISTED is already clear.  Either the delete
sees the queued timer or the start sees LISTED cleared.  The helper
uses hrtimer_cancel() since hrtimer_try_to_cancel() doesn't dequeue a
timer that is queued again while napi_watchdog() runs.  This also covers
__netif_napi_del() callers that run their own grace period, and
free_netdev().  With the fix, debug objects don't report a freed active
timer anymore.

Fixes: 6f8b12d661d0 ("net: napi: add hard irqs deferral feature")
Fixes: 3fcbecbdeb04 ("net: Add control functions for irq suspension")
Fixes: 58e2330bd455 ("net: napi: Avoid gro timer misfiring at end of busypoll")
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Link: https://patch.msgid.link/20261123-napi-timer-cancel-v2-1-00e6fc1be30f@columbia.edu
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 3b235d5187ea8..5a20fcc1c30b3 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6802,6 +6802,19 @@ void __napi_schedule_irqoff(struct napi_struct *n)
 }
 EXPORT_SYMBOL(__napi_schedule_irqoff);
 
+/* Callers do not own @n, which can be deleted concurrently. */
+static void napi_timer_start(struct napi_struct *n, unsigned long timeout)
+{
+	hrtimer_start(&n->timer, ns_to_ktime(timeout),
+		      HRTIMER_MODE_REL_PINNED);
+	/* Pairs with test_and_clear_bit(NAPI_STATE_LISTED)
+	 * in __netif_napi_del_locked().
+	 */
+	smp_mb();
+	if (unlikely(!test_bit(NAPI_STATE_LISTED, &n->state)))
+		hrtimer_cancel(&n->timer);
+}
+
 bool napi_complete_done(struct napi_struct *n, int work_done)
 {
 	unsigned long flags, val, new, timeout = 0;
@@ -6866,8 +6879,7 @@ bool napi_complete_done(struct napi_struct *n, int work_done)
 	}
 
 	if (timeout)
-		hrtimer_start(&n->timer, ns_to_ktime(timeout),
-			      HRTIMER_MODE_REL_PINNED);
+		napi_timer_start(n, timeout);
 	return ret;
 }
 EXPORT_SYMBOL(napi_complete_done);
@@ -6948,8 +6960,7 @@ static void busy_poll_stop(struct napi_struct *napi, void *have_poll_lock,
 		gro_flush_normal(&napi->gro, HZ >= 1000);
 
 		clear_bit(NAPI_STATE_SCHED, &napi->state);
-		hrtimer_start(&napi->timer, ns_to_ktime(timeout),
-			      HRTIMER_MODE_REL_PINNED);
+		napi_timer_start(napi, timeout);
 	} else {
 		/* Use driver poll to re-enable device interrupts. */
 		rc = napi->poll(napi, budget);
@@ -7086,8 +7097,7 @@ void napi_suspend_irqs(unsigned int napi_id)
 		unsigned long timeout = napi_get_irq_suspend_timeout(napi);
 
 		if (timeout)
-			hrtimer_start(&napi->timer, ns_to_ktime(timeout),
-				      HRTIMER_MODE_REL_PINNED);
+			napi_timer_start(napi, timeout);
 	}
 	rcu_read_unlock();
 }
@@ -7726,6 +7736,11 @@ void __netif_napi_del_locked(struct napi_struct *napi)
 	if (!test_and_clear_bit(NAPI_STATE_LISTED, &napi->state))
 		return;
 
+	/* Full barrier implied by test_and_clear_bit()
+	 * pairs with napi_timer_start().
+	 */
+	hrtimer_cancel(&napi->timer);
+
 	/* Make sure NAPI is disabled (or was never enabled). */
 	WARN_ON(!test_bit(NAPI_STATE_SCHED, &napi->state));
 
-- 
2.53.0



