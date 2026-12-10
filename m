Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917142;
	b=j2BYttM+QZB+J0ZKi9wi4SlaF/mKYfTH92L29k/lACcCbT//ODKniacB0kMsuoUKEx3y
	 aQppTsrISyEXXYPHuFl9njduXxoZqxXrmLhYeeqz2VJ9uLuGdIGbIEJTtE6pP4/PLiX7a
	 8cR2nrKJC32SHfADxKSAffAvcLBEX3TEjRjWpXcqnj9iP4rpp8OyvXdaCzg/VKSCmyQl0
	 X6hsNjVKANlQ3HC/NWltPgujucsq2n5ffx7TtCsZXUrU1WLJe4SCoWiM1vDRqUv1RGkdT
	 PCzHuo4laeEw06HSSOR4LhvUgXP0+nkaCLvb/RJXGgZ44vEQy9Xt0im2kcstEGGIphw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b3Db2Qha2wpallYar1X07vabK6hYaJRgXAJadx06SuQ=;
	b=CryZJSauNS2GsU02q2QJTexJjPJdUtIYPgG1wxTbhjaWzyOxLRc7DVQBJnhbSNtN3lab
	 6lPEwLoNv3Vhc1j8+eCjxg1G4vLQdiAqFT5++RE2hf7OUCv051CtgG0oIqPVd3KuXwngW
	 pSIhmmzIsYcS9+6OaUpz20il/eh5/VboxIGW2MJ65ZP+U+YfL9tdQfAZvzKhrJSpGWGDK
	 3XMWPzRH65fOfBHRzPlrJEtFSME8Kmf2otevoahTzhepxgTc3N90vakuFkS8XOPSb8rBl
	 ZN9fzh5Y08AYRejeqwvIpNi3E+Cq0mFk+X7FMCyf2irdDkb1qMdFyINBSl9xgmmtJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TunlCh9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D28606A69E;
	Thu, 10 Dec 2026 15:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TunlCh9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C741F00ADD;
	Thu, 10 Dec 2026 15:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917142;
	bh=b3Db2Qha2wpallYar1X07vabK6hYaJRgXAJadx06SuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TunlCh9A3T0wbKAbGkGRowRw2Gz/q0Wnc7taChxct+7zm6mQAJo8RPTqVQbOzLBoe
	 eTu1h4kTidNHfH9DDzIiPyC4Qe/2cksAKXZMvxgvo5u1FeGQcaKBieMNw91W7BLMdv
	 9qN+IRFDgLXfwP1qNHpieMWeP2/Gh42TsDi6Cc1A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 125/443] virtio_console: defer HVC polling out of the virtqueue callback
Date: Thu, 10 Dec 2026 14:35:28 +0100
Message-ID: <20261210134023.355100757@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 2425a6ad5789f..fde22e601ee79 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1798,7 +1798,14 @@ static void in_intr(struct virtqueue *vq)
 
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



