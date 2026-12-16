Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436313;
	b=ZJqoojVmFU94JdxcOMC9H6wFH58x8T8yt5IqGVS6ygycCH6+YT+kUwjIIHhxIsFv6IIG
	 tU7HaMTx5dobhOs7ThDOnwTRPCYdRTzGssemJ3Tz6a2/jxdPXPIkjxu00qJmWTuPp+4vx
	 ccPiywo81PKKcvsGLYBA7NyBEnzBaVc20HzxKGVdUSQVmopwzhYKb2Vpbfh2K+qSfaQYW
	 f6F3AtJK7jQUHg31B0KP359X/ZRiqzXKLcXmfDrKBylpl0V8XDcbLQsI2axIu88PM7iYA
	 g1Davdu0J01Q6uW/ae00sFbpVCY4FiCK6Nui3p8mpmx2WqMp5ubmQyR9+1U6wPavUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1kpdHnTlropD338uCuWTFusdjXON3kypW8IBrmMw0HY=;
	b=GW0Ebpocg3qWRxnqI+yWy0BbVBtqzF/r8/MJvWxZU1SErW8JuBHSTTEHELWszYthdN+w
	 jNuspcNO1VKoyhC8vz4sOiMHp+Yf0TwHyPYzTTILK9n/2kNLkc27nHBSFYtp32abUqNE4
	 a5/DLuqosKO2zVlKnKL45QXbSBnw7j99ZkDLU00C0fxCQ/Jbyxa1P0TlN7HnrOcPG0ZWm
	 l4IEE5XDvU4OfQ47JKBiH9yOTq1OE2X2MwAZ1VCG79PBooC1Z7aWsqmmLkwerICBvazf6
	 pELEIPmrrtLvn9O7m5CGj6aLQ+x/EXhySqw/Pv6xuayybTnwZVxCWuo4txzkAzLEHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMdY1pQu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC2F606A31D;
	Wed, 16 Dec 2026 15:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMdY1pQu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C581F00936;
	Wed, 16 Dec 2026 15:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436312;
	bh=1kpdHnTlropD338uCuWTFusdjXON3kypW8IBrmMw0HY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FMdY1pQuaIqEuhj/vEc7wCf/4KT2KJflcOPTzHsNr0q/aJ7QxUNpGkx/rHI1xEQ+T
	 WrXlgEcHpcTViPDSzV0Z/QV+wrWQMnwICa6ubY/2GIxqM8FvBa9/uO3TajdgcyvlBO
	 LEprbviFrjee6ght2PqbNji6EI7zw962Lan4zJYM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0984/1124] misc: fastrpc: remove dead context drain in fastrpc_user_free()
Date: Wed, 16 Dec 2026 15:52:05 +0100
Message-ID: <20261216145407.450420604@linuxfoundation.org>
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

From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

commit e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/fastrpc.c |    6 ------
 1 file changed, 6 deletions(-)

--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -563,17 +563,11 @@ static void fastrpc_context_put(struct f
 static void fastrpc_user_free(struct kref *ref)
 {
 	struct fastrpc_user *fl = container_of(ref, struct fastrpc_user, refcount);
-	struct fastrpc_invoke_ctx *ctx, *n;
 	struct fastrpc_map *map, *m;
 	struct fastrpc_buf *buf, *b;
 
 	fastrpc_buf_free(fl->init_mem);
 
-	list_for_each_entry_safe(ctx, n, &fl->pending, node) {
-		list_del(&ctx->node);
-		fastrpc_context_put(ctx);
-	}
-
 	list_for_each_entry_safe(map, m, &fl->maps, node)
 		fastrpc_map_put(map);
 


