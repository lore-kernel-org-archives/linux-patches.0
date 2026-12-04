Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386659;
	b=ma22gOXKp50V+03BvwomZIOqLOj6CSCbd6q6hLofgP50z6ytcrT2lisd45lP88y3qj2C
	 0CEAypYcfF5bs1lWoei6ayK7SzeWIcp5KdgVfySLWqKT5ZmK1UP9IEJUu6tplLG/WtEs/
	 Ii8EI1eWzJfgMP9ArGpkrejXH7062X4Q5sYlWSVtjiyBGk7odq5YnAaCHQsIBx4zcpjTl
	 lhAb8hHnUWHtapJYQifgbWQAWOcVs+Czx6oDZzFflyt/leKB9jBqRATearikZ+RrBmbhr
	 xS4ykpsJyIarVr/DbwJ7vS6j7hd7+eiQ5Z8mktt78D3fiaQDXoz58K4wemj7Iug4PWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/sWWgtFtSC4HmuofRUBdF7jcyGYNejiP6RnZNA5DRA=;
	b=tqp9Q1iiS6MKoUxaS85DyN9KMH+eHJGnwrjVl3UJDiGCrK1X3tzSkH9QZrZLF6eCcDrh
	 RLbXuadjrL5ErZOxqFeGAGGFadYF2UWihCbG5fD+lK6rECboD8ivjvpuzqze1R0K0JI4k
	 KEW+n08LYbZ8sgRwO14e+8YasCnKL8dn7u3gAEoYFPB+tvICz1sOxWunUWTC7cMkwgkni
	 CXzHgUEti8XO+QTlFu9c0eTlUtFNlp0pkt0aYXvK1xBSXkOIgi4I1pGRYNiVBpTVJYSd9
	 URScxauMMrJNd0zL0ZiMAWat1imwA9tvjP/tUNxFTr6RHeEZ4hyPsonR5jaF9H7OlWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MM9VU8O/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3C1606A330;
	Fri,  4 Dec 2026 12:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MM9VU8O/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D411F000C2;
	Fri,  4 Dec 2026 12:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386659;
	bh=f/sWWgtFtSC4HmuofRUBdF7jcyGYNejiP6RnZNA5DRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MM9VU8O/U0ndvPY0nLWBgdADlR7VcweFsjTSx4UUjXF1WEE1i1YWoIMEEvC3DFcnA
	 CJBQ6oWRBEbIhY0e6g4JgpsrQQAd2/sEC/H7Hl2WT273mxjl71y1lWjmLIv4fZT9/D
	 E0tgDga837ZGhROz7vDjYrjgg+4EpGix9AqiX7wQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 1057/1167] net/tls: serialize context removal in tls_device_down()
Date: Fri,  4 Dec 2026 19:08:04 +0900
Message-ID: <20261204100729.727924281@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
@@ -1372,6 +1372,8 @@ static int tls_device_down(struct net_de
 	spin_unlock_irqrestore(&tls_device_lock, flags);
 
 	list_for_each_entry_safe(ctx, tmp, &list, list)	{
+		bool free_ctx;
+
 		/* Stop offloaded TX and switch to the fallback.
 		 * tls_is_skb_tx_device_offloaded will return false.
 		 */
@@ -1409,17 +1411,19 @@ static int tls_device_down(struct net_de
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


