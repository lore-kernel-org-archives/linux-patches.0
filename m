Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382472;
	b=ClAHIa5WWjjVqR8uA+yzigqYL6MsO1aNLyZGRY05wy5n8Ohd+ucBPdd9IvJUDUuulUJK
	 tpE9zGGYa5VNM11tOVJwq/C+RSmHoPV+a0S3+dIY6vNrGTH3tkah/mTN2JlywAmPWSSK4
	 tcVgJiGb1Lge2zjzVaEZlSlVZmDGIxs5E4XDHmFv+HoJJ61hHdNmEDTfJuc4bQcSj5DJM
	 MQf5YpM5YQFbGa+/HCz+Wq2EcdFlth99UYeJn5pVH7o5CjLYkTbweLZZqCWlLp6yXkz9A
	 Fsuz8ELtmmQPnzjIxawMcoBJ0zgjUUWWm4NFF7Y4YrUGB13zxazr7gpyFZBy+QzJ3ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=holqZZD3SXFrTqd7Maiwz5AFVkNhLZqBZ88kgRjTvwk=;
	b=z+BmvCl5R+Tkfw4VMgLmD77Rs4EcAATGCLOKlVTXhs8QmRnjNrjTJQZlpMDkOS3p8qre
	 7ZmE3yWw2DoInHEXyncB17UPuu+HZsdedZT7/miW8ydOR9JA1/av7f9Xnfg39UBmgB23A
	 qzHWlaUGFSUdM2RyeS0ws78ddD97iTiKAEa82bTdTigrvPeHTtFlBL+ppF4/EgnIsoEt8
	 JnGmVnHRZVUi03mel1gS4CIVKiL+RtpqUjA0++L0Zqo4AXkwHlEPV0JFMMtTkKNG/FkdR
	 e5d0cpHYaEoicwqMmK1tIETZPrgQ8QC2/ul7I3fJ4dURS05qr7h+eiy1stgLQYeBFaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g7sOCO2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB917606A339;
	Fri,  4 Dec 2026 11:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g7sOCO2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20FF91F00897;
	Fri,  4 Dec 2026 11:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382472;
	bh=holqZZD3SXFrTqd7Maiwz5AFVkNhLZqBZ88kgRjTvwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g7sOCO2mF7KHbggoTAaEWL13kb99RzVe+pdQKvLFmc8ybKTlDNNRz10V7ErZAO2hD
	 wjI3k0ORqku/H5sGZhOYDJo7htgBP9EScYzRkXT2zTc8hVzOb+CCjOcmVMXWTJ9qHq
	 hmFWpf8YPAlw0PK5Tk5EvTIJSP4AWQ7BfMQAsIk4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 469/703] net/tls: serialize context removal in tls_device_down()
Date: Fri,  4 Dec 2026 19:06:08 +0900
Message-ID: <20261204100640.258325376@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Jaeyeong Lee <lee@jaeyeong.cc>

commit 81c8333141b9aa465d98bb4c035284556e699701 upstream.

tls_device_down() moves each context to tls_device_down_list while
holding tls_device_lock. It then drops its reference and removes the
context after releasing the lock.

tls_device_queue_ctx_destruction() removes contexts from the same list
under tls_device_lock. If it removes an adjacent context while
tls_device_down() is deleting its node, the two list updates can
interleave. One update can then target a context freed by the other path,
causing a use-after-free write.

Drop the reference and remove the context in the existing
tls_device_lock critical section. Keep tls_device_free_ctx() after
releasing the lock.

This issue was found with a static analysis tool.

Fixes: f6336724a4d4 ("net/tls: Remove the context from the list in tls_device_down")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
Link: https://patch.msgid.link/20261112043209.102404-1-lee@jaeyeong.cc
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/tls/tls_device.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1349,6 +1349,8 @@ static int tls_device_down(struct net_de
 	spin_unlock_irqrestore(&tls_device_lock, flags);
 
 	list_for_each_entry_safe(ctx, tmp, &list, list)	{
+		bool free_ctx;
+
 		/* Stop offloaded TX and switch to the fallback.
 		 * tls_is_skb_tx_device_offloaded will return false.
 		 */
@@ -1386,17 +1388,19 @@ static int tls_device_down(struct net_de
 		 */
 		spin_lock_irqsave(&tls_device_lock, flags);
 		list_move_tail(&ctx->list, &tls_device_down_list);
+		/* Serialize the final removal with sk_destruct. */
+		free_ctx = refcount_dec_and_test(&ctx->refcount);
+		if (free_ctx)
+			list_del(&ctx->list);
 		spin_unlock_irqrestore(&tls_device_lock, flags);
 
 		/* Device contexts for RX and TX will be freed in on sk_destruct
 		 * by tls_device_free_ctx. rx_conf and tx_conf stay in TLS_HW.
-		 * Now release the ref taken above.
 		 */
-		if (refcount_dec_and_test(&ctx->refcount)) {
+		if (free_ctx) {
 			/* sk_destruct ran after tls_device_down took a ref, and
 			 * it returned early. Complete the destruction here.
 			 */
-			list_del(&ctx->list);
 			tls_device_free_ctx(ctx);
 		}
 	}


