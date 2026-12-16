Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441883;
	b=S3jEwjdpUn+oWHdWLUemWKSpPUxh1jGq5VHWNfR7fqypeQKhMrWQUngUZYUKVR9gWQdO
	 yPie3mo5grdaa1ge9yQo1LHCRJCbC7dQhFxvpBjIKvY1xlxPbofykPsHVmV/BGCuYq6Na
	 AQ4932zHEakrbDIvZ9bXtet+++wbxR7h3mMMvU7Tqsrijf3MY8yw66KRoZqimIWOp6e+/
	 hQ9kvQjZxCPdgAkCRd0yQ8EgSnWCAvBJSg2Kjcs8PIHC3ED7SQg99q0Ta4FELCuChK4pY
	 wNaql5pSRxTxYuNuD52ha5EofVFMGKjpaw0WG2nH7Ii0w8PcWGiKLxYgwEjpDs/KPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9vr0CwC814n9Y8KDV20bJZdCwT55ni5bBhaRI4whG4Y=;
	b=fIJ/c2/6UVKRxn2GCj7gVDm/V+n7uUior2xzwWR0LLyNhr0wG7wUmNkcDRoCRk55uMZW
	 FPIxp7+dx43tHyCPdr9HHMoRb5fMHO1oPik7xhkX6xiZKt+r7vR8eJ7LvAQnoSeMfVPU5
	 mXhY2nfvo9PO7DIkDP8vjnppNMp+pEZ8vLaRdOLiIjWPE3fEXJTX9m2HXwd6PA6YXBoj4
	 8n6Ulvb1K2+dYbk0eGinF5/ozgl/jAZCHkAE+6kepaq6oEwTu+GNSt0gofdzJFHUBfuO6
	 mu3Ayln9TfNribWockv3uCk8jh0gDvpmXfzR0McMTRGx4yk+HqYm/jkD7lqMvoxzVVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TwmY+0Xi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180C8606A31D;
	Wed, 16 Dec 2026 17:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TwmY+0Xi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3821F01562;
	Wed, 16 Dec 2026 17:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441882;
	bh=9vr0CwC814n9Y8KDV20bJZdCwT55ni5bBhaRI4whG4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TwmY+0XiXIeCe/vwIPLF1r5NOjUV7LPQAjXsbAVR+mTHZowkc+OMhBn5ek0j28ppR
	 w/LE/FE2wyUW3zoNgm1w4JenCqWxmUV754oa9D2Tz2FcDOIgcnyzc5PSCd5KYSAbtY
	 9ljiETRrlUcgnDPA5ebZjYe/TjyyXiPfUM9/qCKU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 582/747] ring-buffer: Avoid reader_lock deadlock during panic
Date: Wed, 16 Dec 2026 15:50:52 +0100
Message-ID: <20261216145321.365339274@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -20,6 +20,7 @@
 #include <linux/kthread.h>	/* for self test */
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/panic.h>
 #include <linux/mutex.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -5755,7 +5756,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_iter_peek)
 
 static inline bool rb_reader_lock(struct ring_buffer_per_cpu *cpu_buffer)
 {
-	if (likely(!in_nmi())) {
+	if (likely(!in_nmi() && !panic_on_this_cpu())) {
 		raw_spin_lock(&cpu_buffer->reader_lock);
 		return true;
 	}


