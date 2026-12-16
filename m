Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445181;
	b=atd6WrIjjlMk3DiGRnUi2Jn6JE1aQX490MXUHD6I2zgpTfnVJd9Ldx2KhC/3wqFQ7++b
	 itN51ROD8Qs7Rnq6zLwqD3fHyK6JNGT2E10bZOwEtwsdC0PLPD1439sJD4dhDNka/zPfX
	 k6odRB6oXCzLIeyl+VbCJtwLIF55+q4XTFLm8CDXTx0NMroxB58P6ncwcAH94WZyn9LAs
	 /MxlS/+8IgXqdTfOHZPE4pvlfF/TXyfg5afIPxQoznKHgx0h+ZZEyzUdSt2YHaWrA/3hp
	 BOpnPO7KRICfqwoYmfYotBdfVnexHPLBDehSWA/6cCo3rP5PIv/34TipiSOme8Abqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DtZc4zoOjmC5Wkp9z9BvFybsoe4sOcZTIic1kPZmgGM=;
	b=KeH58ZFANPAAE+FGTNFAY6ObrO9WD914NAwSFNpND3gSjvZCMKSZf4d2HEvEiuhviWuM
	 hzz7bjA2muLBDMmQ3k/jZ1QnSHPiBtLd+qQEv3VkyQiJY23V1KDd4G99kzKhVxTCbT18k
	 HRy4rTc6IHNt3309nbrD7xnOvR4bG4ZV9Ms/DXF9zjPX8HmGwq/ujxiMlnhhfxETGgL9V
	 1KSBS1CdkNVu7xpkqjlZGHrkC2KdSL5NlfteaeWhDQ0GhXk7vDzvOLN7TSHMvZFaaSkrJ
	 +wpmeJ165bktQohhXqpjKTTXvLL05Xaox6DO8Ss8m3eSOkMhX5Plel8mWfek1/M2jEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oM1IMhib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4198606A31D;
	Wed, 16 Dec 2026 18:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oM1IMhib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE1C1F01562;
	Wed, 16 Dec 2026 18:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445180;
	bh=DtZc4zoOjmC5Wkp9z9BvFybsoe4sOcZTIic1kPZmgGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oM1IMhibIITdMLjQj4dgcJhTs30DoxpW1FArrzHECdjk8DtKR9QaZL/FSOlSbh3EV
	 GPsXjcO+oE/Qk5exWv9obwJXA8llXFyfilEgQtnBMbp9OtWkJsql1/9U8W3KteueWM
	 Nc4VDqS2TzTsq8NJOkIejwFiWp4XjxO6oHtzOQ5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Mani Tofigh <mt4022@columbia.edu>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 370/540] net: dont leave napi->timer queued when deleting a napi
Date: Wed, 16 Dec 2026 15:50:27 +0100
Message-ID: <20261216145256.552183957@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Inlined the upstream timer helper’s logic in napi_complete_done() because it was the only affected call site. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index dc0d2bf3c3a76..d24830eca6ff1 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6289,9 +6289,16 @@ bool napi_complete_done(struct napi_struct *n, int work_done)
 		return false;
 	}
 
-	if (timeout)
+	if (timeout) {
 		hrtimer_start(&n->timer, ns_to_ktime(timeout),
 			      HRTIMER_MODE_REL_PINNED);
+		/* Pairs with test_and_clear_bit(NAPI_STATE_LISTED)
+		 * in __netif_napi_del().
+		 */
+		smp_mb();
+		if (unlikely(!test_bit(NAPI_STATE_LISTED, &n->state)))
+			hrtimer_cancel(&n->timer);
+	}
 	return ret;
 }
 EXPORT_SYMBOL(napi_complete_done);
@@ -6664,6 +6671,11 @@ void __netif_napi_del(struct napi_struct *napi)
 	if (!test_and_clear_bit(NAPI_STATE_LISTED, &napi->state))
 		return;
 
+	/* Full barrier implied by test_and_clear_bit()
+	 * pairs with napi_complete_done().
+	 */
+	hrtimer_cancel(&napi->timer);
+
 	napi_hash_del(napi);
 	list_del_rcu(&napi->dev_list);
 	napi_free_frags(napi);
-- 
2.53.0



