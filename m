Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435678;
	b=X1qx1mtztBTCyI/ZdyIdcAP7uY5ZavATUGOD+4CGbLDocTMTRWA+OcNjFPvuo26zxzte
	 1xumuLsN8c5ZAocr/UD7lLxQJBw59QL2Ve1zUuHMJGyzZZvj27O+IqLRUQ41I7Fcqh6Db
	 I30x14fxmW3DMmmISqVARh9QeDlNVQ5QmfU4eZEYFQohcQHBm13OTqPCzK/L6DCqC0SQr
	 zgJ64ps2Q/gmwoYrOwULiUHsNW6ed24LhteqFMlX8MKCuj6s0vOp9andU3Z0WbXfbUzwR
	 vs0OuVGjDs7BeGXUJCqrU/XtDJ6PvfcFF4D7uN4FBvHcYrZ43HLRfo2PaLU2rt50/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IYXcbIXc/aap5Jo0S2qWC4fezdJpzYg9edwSq3uJezA=;
	b=DHZiy35/NeF24x0fgQ1N7jyQeSzoXqVPfp0RVFqAL+wiKsYtaLCang6daGnrlwOAyOuf
	 gFaWJjB03t7Y/HUEaC9Aknre2ryQWzh3zayJw3nxkGj94Oi/rg77gvPBMv+hZRpw49XO1
	 Ru2bENMnj+gfMEM7cicH8lUc8x5bUL3hSGpU2xAopYKq9yO4MzrY2kJX7Y7Ru/Fpeb+r/
	 jNXCgN+kwlFkzAenvw9o3/ZRI5QxCkWKOAj3k4YksOrODzi7XRDp+ZPlaM+G2qkoklnk7
	 6v0AB0NRgujseEkHrliNrDJ5gbg+nexFyCxzte90ti79QThkjkq648U5eLOyKfuE+Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBe98ZHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC3B606A326;
	Wed, 16 Dec 2026 15:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBe98ZHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4F41F0156B;
	Wed, 16 Dec 2026 15:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435678;
	bh=IYXcbIXc/aap5Jo0S2qWC4fezdJpzYg9edwSq3uJezA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tBe98ZHhp4Rr16pWYbttnFA2BbTBUP1s8f9uKvVKka9MOjrzZX6vgKZr56vwaDTl2
	 cXRf9agldeqCAexSKBhMkqKTRAdOW1WqnpkA8C5Pk9AizU0OJpReXnLWlxSDfKLSqH
	 oHn3HxJJr/bCSh1cMYtOBuApgjU6JHat34EuTFDs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 0778/1124] ring-buffer: Avoid reader_lock deadlock during panic
Date: Wed, 16 Dec 2026 15:48:39 +0100
Message-ID: <20261216145402.298132974@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

commit 19a9a8c4c63bd4335e70d0771463c88f76048e77 upstream.

Although reader_lock is taken with IRQs disabled, panic shutdown can
stop CPUs with NMIs (most likely if the first attempt with maskable
interrupts failed). Those NMIs may stop a CPU while it holds the
reader_lock. Use trylock when panic_on_this_cpu() just like in_nmi().

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130152335.2304881-3-vdonnefort@google.com
Fixes: 289a5a25c5d0 ("ring-buffer: Give NMIs a chance to lock the reader_lock")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-trace-kernel/20260924151509.23AEE1F000FF@smtp.kernel.org/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ring_buffer.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -22,6 +22,7 @@
 #include <linux/kthread.h>	/* for self test */
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/panic.h>
 #include <linux/mutex.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -6323,7 +6324,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_iter_peek)
 
 static inline bool rb_reader_lock(struct ring_buffer_per_cpu *cpu_buffer)
 {
-	if (likely(!in_nmi())) {
+	if (likely(!in_nmi() && !panic_on_this_cpu())) {
 		raw_spin_lock(&cpu_buffer->reader_lock);
 		return true;
 	}


