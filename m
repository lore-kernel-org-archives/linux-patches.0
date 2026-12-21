Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869623;
	b=1ExqwIoKojxF9O8Viq2G3soN0QXifT/lT8qsyMIvSuFkv8esoigp+3I8gqWGVbXBaveL
	 nOdKAAnA4AGLV8ZYGy0iNhjFqFEvpuOrHT4aHA2o9gpkashMCV817VlleZ9HhWe8zG18y
	 qczYH1eJVSnIFmg1KKU16Ka0W/6ljTniRgjRiO8qWqSQateiz86kC4cniARemZ5TQdfeY
	 gOBoittx90rcZ6zW/vXsAh9zLr3e27+wrMiXTikMI/zSN8FcYWvhi6cWflEk4TWVz61cb
	 Dcb+OFBOEDZt4jTqc1gBL2PuIhGVV8bg1pACToojvtQEgbdiMu7XeCQ3XkMGSwZlKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpoPTPR0A/PEn4Hg6jODzBe0i3uvIGxTx+9GSXUmwlQ=;
	b=wkhb2I7Yyb2jxdwvYgZIhQog8ibseTcskwiHpsoB9kL41PauJ4rY90QTxd5Uoxu4AqIq
	 OOGQH5XpgURMgvcJO4vHrcPHNYvIcRVa8ySOnh8MKAwPjMmx90X9bjxe7OaBxjwVjwlN3
	 7iCDREPFx92iui8kVsdFU+WbSCdDxFbOEoCHmqtsztWuY4VSy+lUJCbM8zdCNAXR2ka7s
	 A1XeWrKfodP3fHDzDZ7AXdv9/3SX6Pu9IT7lhIPtcp7cqeVcBwIAYaoJu9OyocobecIAj
	 fe1mZhjh41ezMEVAlIgcJaH8WKjtIOpp+dW254p0nGjE2bp60NpX8ySyESOjZSVXT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Yd3r0Zb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EDD606A333;
	Mon, 21 Dec 2026 16:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Yd3r0Zb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C511F000D9;
	Mon, 21 Dec 2026 16:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869623;
	bh=TpoPTPR0A/PEn4Hg6jODzBe0i3uvIGxTx+9GSXUmwlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Yd3r0ZbbVOe2E5p00DsKeSKi4Fs6KsghTcxTln4ACCo0rJvyH3zYTJkCE8qif2aO
	 TECS/9kvld/lD7eZjFXaE8QVQG5AxO3Ms0lfkozNDbJyz+WFliI/2vSN4iOkPIpU/n
	 6d6KbG5uaOhzsS8MftMqVhgb/3ekTuqEgGVHQpm8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 109/336] misc: fastrpc: remove dead context drain in fastrpc_user_free()
Date: Mon, 21 Dec 2026 16:50:50 +0100
Message-ID: <20261221155105.870660005@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

[ Upstream commit e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2 ]

fastrpc_context_alloc() takes a reference on fl via fastrpc_user_get()
for the lifetime of every context, and fastrpc_context_free() always
unlinks the context from fl->pending before releasing that reference
with fastrpc_user_put(). This means fl->refcount cannot reach zero -
and fastrpc_user_free() cannot run - while any context is still linked
on fl->pending: whichever context's release happens to be the one that
drops the last reference has, by construction, already removed itself
from the list a few lines earlier in the very same call.

The list_for_each_entry_safe() loop over fl->pending in
fastrpc_user_free() can therefore never find anything to iterate. It
has been unreachable since fl's own lifetime was switched from
file-close-synchronous teardown to kref-counted teardown; it was never
updated to reflect that the list it walks is now guaranteed empty by
the time this callback can run. Remove it.

Fixes: e85eb5feca8e2 ("misc: fastrpc: fix use-after-free of fastrpc_user in workqueue context")
Cc: stable@vger.kernel.org
Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261127104354.8452-4-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/fastrpc.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 689fff5eeec3d..6bc83174cf285 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -492,18 +492,12 @@ static void fastrpc_context_put(struct fastrpc_invoke_ctx *ctx);
 static void fastrpc_user_free(struct kref *ref)
 {
 	struct fastrpc_user *fl = container_of(ref, struct fastrpc_user, refcount);
-	struct fastrpc_invoke_ctx *ctx, *n;
 	struct fastrpc_map *map, *m;
 	struct fastrpc_buf *buf, *b;
 
 	if (fl->init_mem)
 		fastrpc_buf_free(fl->init_mem);
 
-	list_for_each_entry_safe(ctx, n, &fl->pending, node) {
-		list_del(&ctx->node);
-		fastrpc_context_put(ctx);
-	}
-
 	list_for_each_entry_safe(map, m, &fl->maps, node)
 		fastrpc_map_put(map);
 
-- 
2.53.0



