Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910689;
	b=1gUlI0zwe+/3kUsM3lf2WbQgDUIgdUr4AryXzMjXCNj3pP8hPOai69UZfdXT7FnUQk/H
	 R3UW7mQFGaLVdgVxOxO9+jya6u8SNzD2d1NFZM97+Vn6BXtlGtCpekPix3YOd2ATSLkFZ
	 Coj476gfWacFc2ZJp3k9hiyZC006wd60dfhr2k7SdiyODW8zJJGgyawmtuwDNm4igU7GW
	 FgysmrJb5fWU3pv5pPSPr7vzudspNPdi8HToLYV+2rjhh1x5E1l+nbZt96EaGiDaDi+V3
	 d+kp6oZ3Ppme673EawFEbjtkVgJXG3OzJfdBXB07w3LaKO+8SUPyldlarUhp2KZ+Fmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CJpOJT7mfFrYlPZRPORYsrFVqOYShIoPS27CiCeEARA=;
	b=oZfDmMaHagAExuUTjI/KkexoI6d59I/9COQBvzCUvL0dPPhVRmfLhFMUjZvYr0RUGMVL
	 fRR3YZO0a330P3tj7pB7EY/4r5CqeR2O6tyvEb9vTxCvSZVrpJGJqPqY0/9PuHlrMFzyX
	 SY3Ry4m249Ixy+cQ7yXKrvoWIb5cUbgO22WRjQdEGPkrHIKz/iLkQn0H/I0uiXQ6tB6qc
	 yiTZ5O32OYbO99wggZ9vslnMt6pu4B9aPv6e/GA+Q+6E1YtCvkFKz9+0uGWOB5zl+xI06
	 jtkEXtk7PrvgmIDTayTv+baGQ1/LGKLReibLnOrpHPhDrNoNAE0z6OVzQJzZq7iux1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0E0WdsNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6C1606A6B3;
	Thu, 10 Dec 2026 13:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0E0WdsNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5191F00A12;
	Thu, 10 Dec 2026 13:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910689;
	bh=CJpOJT7mfFrYlPZRPORYsrFVqOYShIoPS27CiCeEARA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0E0WdsNNbNXpgYP5th6NexEdZRWe+3jZQI6wHxUOUikpvvwOeh4AwXnqsl9WPa1w3
	 qNyFiumix6lypnQVKQzre/2tsbCHLX237wpOKcvXIrjTY91qQ7RUdsFST7Brc4Xwpx
	 AA0G9z4WwEr+B5XIrb73Vdyr5JcM+72az7VHQXtg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 163/509] virtio_console: defer HVC polling out of the virtqueue callback
Date: Thu, 10 Dec 2026 14:35:10 +0100
Message-ID: <20261210134027.682151135@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 019bcae81af5c..c5b3a6c0ff3d7 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1820,7 +1820,14 @@ static void in_intr(struct virtqueue *vq)
 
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



