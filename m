Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914215;
	b=AkvpY1Iyu3+Q4BvQhjWAaE7j04DwA1sy324qq1f39ZEyqxVZI017NZpUPJ/LJbfOu1dP
	 Poayzu5MHfryu9E730sy6RNgNGivPw1MGJr0R8+E8DjAljIvtgKm7dMPdbv/g4Uf7hDyx
	 LZ+aEtqbkywygfpToOc//GeR5WD9MpiopKTuygH557m7f0YHzhLU69q8eKbcZFRV7IF5q
	 rP3JT/JyM2DePbLDTAipX7ZyOo0Vui6SLyj9tExvbuu+aGKxyO3XGQrTelPsnJ+4Oc5GH
	 /3YLnW0Un3dq2hG3e5PKfMEwCZCDAjFXk/kCWte6lKZQaGjWaBTfUdNbS7iYTUKvVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WgaCroaDdgq8np6nPoI8TiWIZRjiKZkoFRFkxv8xmJU=;
	b=X1UZ/po0qkuDcovh32RS/09N6E/xpk29id6Q0EUmDd6BdubOeN0QIX4NvhS06XFVhv90
	 AWbncPKrfPaHGNAYH+EunHz/ubVQ428hq+Xa63n72N6t8mKKs3DEvkExBoWpJ+XJKdnrw
	 VenO2R/2ufQHdWjIMpT18kwD4JGwui/jJ/jBqh3xLOwcOQ4UrppnCJb1zhbz/M6wBeCBH
	 ffqhIhg8aD4qLbfeZBPUwBc0MiPci+zWvt8cN/7R1CGTjR3R8dJoNvQ0rVar1ZjmxDmvF
	 hSfolbACzchH36loIEKROFSlRuWar4KDuBcvhF2kOIWY/xtqv5FlAxgdnUWmNjUbnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLxNnjLB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8248606A31A;
	Thu, 10 Dec 2026 14:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLxNnjLB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFAB51F0092B;
	Thu, 10 Dec 2026 14:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914215;
	bh=WgaCroaDdgq8np6nPoI8TiWIZRjiKZkoFRFkxv8xmJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JLxNnjLBZHElYIU8pQtsyfoR++zBMFmcwOAISItFBX7KvEdFFzVJquzsFXJEcInLJ
	 7aub92c7UK58SgzTuFIiqAhfMqSlHc9dt5n9M/UuyaKgJPJB3Exq4tHU0adiKDcuKq
	 rfSIVY04X9VpEBL8Y0ATD4kfINZdqKqaTiDsK0o8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 189/592] virtio_console: defer HVC polling out of the virtqueue callback
Date: Thu, 10 Dec 2026 14:34:20 +0100
Message-ID: <20261210134037.299172442@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 7559ecb9b4d90..99c5590415180 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1761,7 +1761,14 @@ static void in_intr(struct virtqueue *vq)
 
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



