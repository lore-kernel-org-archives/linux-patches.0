Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915801;
	b=z+YXIy6MrEK0A4xHQqXA3MPNxStGX8QA949vxm04oYmA+9KRCvSHdEA6NVkhXUB2om1p
	 2qoAbO0IipQJ3juBb4I0mLYEgRmDZUPrMEph+1Gnk0CLrvuO0brt2d8gi1vfLOGMNYqHj
	 SvnKkWgIhoHFpOk+9H9Rlj9MxZl2qFsp6ei8MkIZvVhxifQX1pL0U4iC1cHVkQpf84os+
	 Df2xRMh8YjoMcsbGUFocyRQvyypB/VR9UK0vEsw1Xc6CCsqNRq6B2f5lE042pJrh4PiHO
	 9qPYKxP9Lg1tRQlM8zvZBPHV7GTkGCPwYcMohB3TozmoE2Zhcc1/k4OrYOKhyUPcmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENortKjaoaN6MHueJBS4fMtGagARC8pn2KanpXd5FIs=;
	b=foh8Ie7u44i8AG+NLASrpz5Vx1jKKnPyRFRjCQUoAS8Yqn0RJb5FGeyJUnDSHuOqucjT
	 yIvuSREApMi44TL8ogEE3RKasdP7miK75T68vL0y46VCYaC5U34ihxGAezfnL/zZUWqg+
	 0f5Rt7zqlR8NjsUYlalQF0jxjew1n5dQEkUWuW4HcgzSCBUG8wCLceFmaqcKcXNTRkJz7
	 okhQvU0K9kHBbzYhf4QiLw+7ux6LX/F9iovVmf3zWYkhJQoE0mtATAe2Uy+NCOx9rXVO5
	 Xoro1Xpa7zZthos7R8J02Cpnu/w1ThBOoO0rYdN0Vsj/bUibWAILQJubqJTHnO0gtHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUw2lV7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29D3606A31A;
	Thu, 10 Dec 2026 15:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUw2lV7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415CC1F0092B;
	Thu, 10 Dec 2026 15:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915800;
	bh=ENortKjaoaN6MHueJBS4fMtGagARC8pn2KanpXd5FIs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sUw2lV7TrHZfknYgnX1MiYzuIJU1p09kIjnzGvS8A00GaCAYDAIXJC+KZgYk6OThP
	 tYMbaIaQmXwohAl23dBVM1T7rKEZz2MWSeYO/YsbrwkB/4wkEsPwYNX5VW4ktvJUap
	 TLBcMNcERIqUYXJeOlw4FZqI+bZdtYG757Pw3m3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 160/502] virtio_console: defer HVC polling out of the virtqueue callback
Date: Thu, 10 Dec 2026 14:35:08 +0100
Message-ID: <20261210134027.447741545@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 02a5bb356418a..1fdc8b073ef25 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1794,7 +1794,14 @@ static void in_intr(struct virtqueue *vq)
 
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



