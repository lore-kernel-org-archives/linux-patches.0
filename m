Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912075;
	b=qkvBYODqiKO8w78e3DPEChgSUhZEiZnT5GtybqjgCfkFs8bUq5RVmNV8u7Ld3O5UNUFm
	 G9yRJ9OMG+Vh0BD4TTSbOq++GNz80AmCLWFTr9Bzo73gv9BhcYqQk1TOOTlRLkP6YXtxq
	 kQtHPOw7f11NQt0wqgaNbVjw3wUpg5ilzdHNWMIofAF9qmJv3oBrS1VAXSFRLsnWgZGdD
	 uhnbcTAHWN0nYIftErRWi3Oq0EC6yN8u0nQ10jhD/CNnKWkXdXdah0n7ovvDZ3dgjNgh7
	 Fs+JZ/Tvztd8nQ9yiCPbkomYqw1tmvn1psPN4GJkgOCey3lnKF+GKbR4m5thh4J2Now==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9QU91aVU+OhYsUPAsSpWylITZE9JZwXfcQ9oTCyDC4M=;
	b=lr3E1KwtBVfRl958ZTsYM3gRkgzT6zONu1I7egnAVYhQTytWqFq94D5psGvZn9TS7Pii
	 3p0se5VJHh5m9pWr+REtkYu2Sy3Z7y1odGsVbv8d0RhcGpSsaI7aTX7q6Ab2NPEWu3hy3
	 ml2ZdT2QuQWhslmGDgkvdz2Pwn1pgmFH7m2oSbgQybmnmvpBJBz0Oi2s7iIbOLNkBUByZ
	 LaYAuiThB4gW112q2enPVvzHuyFMcXOFyrVZ6cGEAIQ7oa2MjSZ304FjvbPI6g1C5N+F4
	 5mfRCPoYDPnye+YIIVtD1Ad9JAqoJjqti6Rn8u+AlpPOnag48W2WrcVfgZr9RzneThw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zzf+JXG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA46F606A31D;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zzf+JXG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456931F00A10;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912074;
	bh=9QU91aVU+OhYsUPAsSpWylITZE9JZwXfcQ9oTCyDC4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zzf+JXG3pz8bB71EroF41Ii5e4wZuphI1iAL6exS601IYWdTJqABCHgc0m02IiHYn
	 mopwqg1hlbCRfNo5E/nq91i1IMPlZFgtMWaLaJhKRpFOv56ZwRQyW/q5RE/PHMDylz
	 Q5nsMoHZRk9FmMzomoBzYVDr5icHIaapKSmwkt98=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 146/588] virtio_console: defer HVC polling out of the virtqueue callback
Date: Thu, 10 Dec 2026 14:33:38 +0100
Message-ID: <20261210134035.848178250@linuxfoundation.org>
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

From: Yaohan Li <shunsheng1218@gmail.com>

[ Upstream commit bf04ebd04ece76f4d1f52ea45b518e0da9fde1aa ]

The input virtqueue callback calls hvc_poll() on port->cons.hvc
without any synchronization against HVC adapter removal.  A port
removed via a VIRTIO_CONSOLE_PORT_REMOVE control message runs
unplug_port() -> hvc_remove(), which drops the adapter's last
tty_port reference and frees it, while the callback may still be
about to dereference the freed adapter:

    BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave
    BUG: KASAN: slab-use-after-free in __hvc_poll

Both sides hold only the port kref; nothing protects
struct hvc_struct between the callback's pointer read and its use.

Do not touch the adapter from hard IRQ context at all.  Only wake
the HVC worker with hvc_kick(): khvcd polls registered adapters
while holding hvc_structs_mutex, which also serializes
hvc_port_destruct() before it removes the adapter from the list
and frees it, so the worker can never poll a removed adapter.  The
callback now only reads the adapter pointer value (never
dereferences it) to decide whether to kick; a stale value can cause
at most a harmless extra kick.  The IS_ERR_OR_NULL() check also
avoids waking the worker for a port whose hvc_alloc() failed.

The price is one extra scheduling latency for console input
delivery.  A 64-byte echo benchmark over a virtio console port
shows no significant difference (RTT p50 0.089 ms vs 0.083 ms,
855 vs 767 msg/s).

The race and the fix were verified with an injection-assisted QEMU
setup: stalling the callback between the waitqueue wakeup and the
adapter access while a QMP device_del removes the port produces six
slab-use-after-free reports per run on the unpatched kernel and
zero reports with this change.

This issue was investigated and the fix was developed with AI
assistance (ZCode/GLM-4).

Fixes: 203baab8ba319 ("virtio: console: Introduce function to hand off data from host to readers")
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261105114450.971521-1-shunsheng1218@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/char/virtio_console.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 750c15966d00e..f5268a2732080 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1758,7 +1758,14 @@ static void in_intr(struct virtqueue *vq)
 
 	wake_up_interruptible(&port->waitqueue);
 
-	if (is_console_port(port) && hvc_poll(port->cons.hvc))
+	/*
+	 * Leave HVC polling to the khvcd thread: it walks its adapter list
+	 * under hvc_structs_mutex, which also serializes adapter
+	 * destruction, so it cannot poll a removed adapter.  Do not touch
+	 * the adapter here: hvc_remove() can free it concurrently during
+	 * port unplug and this callback holds no reference to it.
+	 */
+	if (!IS_ERR_OR_NULL(READ_ONCE(port->cons.hvc)))
 		hvc_kick();
 
 	kref_put(&port->kref, remove_port);
-- 
2.53.0



