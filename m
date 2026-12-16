Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435820;
	b=jwhBE2P7cgNKpgOPqLifkk7DotekEB02UTFaCYaMX79xzKvUzJKqpQ5L56s/CZscwyx9
	 JlxcbCeU4Sw+GFvQU/aXt6uhbTmX3WwlKich9wja8eOoV9aMkBgaaiX6Vo//ftCDFi711
	 tig4fw5WQMA3JrzXbW1cz7G2a/nhiurPaxPfjJH7bQ4/xq9nai+A8bP6qvAW3Ad3UYaJW
	 +Y5mz1xe0UjAgpg8O5mstYVXE3bf6AvU0uJ2dbyvgJ8OoQvQZa5hpd7lKO++bf0zmRreW
	 d69bZ11dkqLqTb/7XpB/U0e0f7OQt+qssFzbT71qhNQswsmMqnfQ4BIw+KaoZstuUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fradYP6/HOTyT+G4krrnnD/nERm2W/QJSpE97+5NctI=;
	b=4fOJYzhy2pxqWsGEBWlzuaEK4s+UH/YPeIqhF7S4adXjQRO6YgG4494lMiONfVa0Q6DP
	 PGjTlZt9pk12HixfGYNDzv1wM8LHU/CO4acF+FkG4lD9xEdBFjK2HxImvE94YoRPO95cx
	 Rn1WvnJKaVuTeWwDcGmweDdVzeY1FoAYoYr79Apl0GcxFaVCo7Xr+D3XikFqKRAj64sfO
	 nCaLxWbd/YS2JfnjkDrrA79qoNtSA3IoxiKeF/sAOeFsMmvOgToqKd/Z2wECIo0V0MHT6
	 ZJOrU1XeuQhbS2DZDoMUsjy/OkFh1uoTS2/xU5LXq678HhWvPRkxKluqYbPWGGmWpjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mBfdsDlH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4E2606A31D;
	Wed, 16 Dec 2026 15:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mBfdsDlH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95DE1F01567;
	Wed, 16 Dec 2026 15:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435820;
	bh=fradYP6/HOTyT+G4krrnnD/nERm2W/QJSpE97+5NctI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mBfdsDlH6UT32Iu+knA1O2mNWmcg+Dl5ilCCylA2TNh97lD633BGuRnp6lG6tSqGt
	 GMeUwaBRY5fp1Jbx/xvCW+zxIuXNV+ftnYS4pySwtJzmkHu2maQkzGgPhxTLoVfYnu
	 tx0jYLomGIKUP6wsypfdet+zKY8VIUSO46YVfYfI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Curtis McBurney <cmcburney@telcobridges.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 0836/1124] net: keep txq->trans_start on repeated netif_tx_stop_queue()
Date: Wed, 16 Dec 2026 15:49:37 +0100
Message-ID: <20261216145403.775207998@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Curtis McBurney <cmcburney@telcobridges.com>

commit 593142f8baa58b5b06ee35f4e15cf0f490f9695b upstream.

Since commit 95ecba62e2fd ("net: fix races in
netdev_tx_sent_queue()/dev_watchdog()"), netif_tx_stop_queue() writes
txq->trans_start on every call, also when the queue is already stopped.

Several drivers stop the queue from their periodic Tx hang check and
leave the recovery to dev_watchdog(). e1000, e1000e, igb and igc call
netif_stop_queue() or netif_stop_subqueue() each time the hang check,
requested every 2 seconds by the driver watchdog, finds the hang again,
and do not wake the queue. Each call now moves trans_start forward, so
dev_watchdog() never sees the queue stopped for longer than
watchdog_timeo (5 seconds for these drivers). ndo_tx_timeout() is never
called and the adapter is never reset: the driver logs "Detected Tx Unit
Hang" every 2 seconds while the NIC stays hung.

Return early from netif_tx_stop_queue() when __QUEUE_STATE_DRV_XOFF is
already set, so a stop on a queue that the driver already stopped
writes neither trans_start nor the bit. A queue stopped only by BQL
(__QUEUE_STATE_STACK_XOFF) still gets a new trans_start when the driver
stops it. On the path that sets the bit, trans_start is still written
before set_bit(), which keeps the ordering against dev_watchdog() added
by 95ecba62e2fd. The early return issues smp_mb(), so callers that
follow the stop with smp_mb__after_atomic(), such as
netif_txq_try_stop(), still get a full barrier.

netif_tx_wake_queue() can clear the bit between test_bit() and the
return. The queue is then running, as if the wake had come after the
stop, and the next stop writes a new trans_start. Setting the bit
without writing trans_start would instead leave a newly stopped queue
with the trans_start of an earlier stop, from any time before if the
caller is preempted, and dev_watchdog() could report a spurious
timeout. netif_tx_stop_queue() is the only function that sets
DRV_XOFF, so every transition of the bit from 0 to 1 follows a
trans_start write by the same caller. The time between that write and
set_bit() is unchanged from 95ecba62e2fd.

The issue was observed on a system in real use: a hung NIC kept
reporting a Tx unit hang and was never reset. Code inspection then
pointed to 95ecba62e2fd.

I reproduced the issue and tested the fix on an AlmaLinux 10 kernel
(6.12.0-211.74.2.el10_2, which contains 95ecba62e2fd) with the e1000
driver on a VMware-emulated Intel 82545EM. Reproducing required
modifying the driver: a test-only module parameter makes
e1000_clean_tx_irq() report a Tx unit hang on every hang check of one
interface. netif_tx_stop_queue() is inlined into the driver, so the
patched variant was e1000 built out of tree against the 6.12 headers
with this change applied. With the fake hang held for 30 seconds:

  unpatched: 15 "Detected Tx Unit Hang", no NETDEV WATCHDOG,
             tx_timeout 0 -> 0
  patched:   first "NETDEV WATCHDOG ... timed out 5052 ms" 5 seconds
             after the first stop, followed by an adapter reset; the
             cycle repeated 5 times (5052 to 5584 ms), each time
             followed by a reset; tx_timeout 0 -> 5

This patch was not booted on the net tree. The KUnit tests added in the
next patch pass with this change and fail without it.

I wrote the first version of the fix. Claude Code (Anthropic) reviewed
it, wrote the current change, built the e1000
reproducer and wrote this changelog.

Fixes: 95ecba62e2fd ("net: fix races in netdev_tx_sent_queue()/dev_watchdog()")
Cc: stable@vger.kernel.org
Signed-off-by: Curtis McBurney <cmcburney@telcobridges.com>
Link: https://patch.msgid.link/20261126160117.652865-2-cmcburney@telcobridges.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/netdevice.h |   14 ++++++++++++++
 1 file changed, 14 insertions(+)

--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3794,6 +3794,20 @@ static inline void netif_tx_wake_all_que
 
 static __always_inline void netif_tx_stop_queue(struct netdev_queue *dev_queue)
 {
+	/* A queue already stopped by the driver keeps the trans_start of
+	 * the stop that set DRV_XOFF, so repeated stops from a driver hang
+	 * check do not postpone dev_watchdog(). Neither the stamp nor the
+	 * bit is written: a wake racing with this call leaves the queue
+	 * running, as if it came after the stop.
+	 */
+	if (test_bit(__QUEUE_STATE_DRV_XOFF, &dev_queue->state)) {
+		/* Full barrier, as given by set_bit() followed by
+		 * smp_mb__after_atomic(), see netif_txq_try_stop()
+		 */
+		smp_mb();
+		return;
+	}
+
 	/* Paired with READ_ONCE() from dev_watchdog() */
 	WRITE_ONCE(dev_queue->trans_start, jiffies);
 


