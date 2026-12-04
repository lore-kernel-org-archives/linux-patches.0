Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383640;
	b=h7J07JNe5xFuWgLJ+Ft7csXTFZXyoUyAe/mO1G6m2s3RzrncZK3HEcnCW73vgHbBEV8E
	 3IgCadiDqJ7JZCUBBckm55xnS7Lea1dqxw5Bfz5HGtzNGnqEBrJZJlkl4gQqMbIXihRVx
	 kk9U3Qi4KfJVnbKMK8XBBVcFZ5cBeHr4msMU0wMKfCFKYgvn+l8GpmF06pPrB1QtOLrsK
	 JvNppLrMv/DFRsypymWZkx/6el3qYUMy5VKllE/3Z7WwAltcYjFlxH7lMCu4pt+GUmGR9
	 3czz946dfqlF7gENVvvxbYJRlNVKg0jJNMx9mpwTzDP9dJst0sE4R7E6zHSRWi6GI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VJ9Q18fynfh0pBNh7ok/VXS9acVEP958aFKCnCN8bk4=;
	b=5AeFZxfb3XYjAMkkrTc6D/tmyM+GNTRopaE+gYPT8VD+v7koPxGDwc6CAP9q0NV7Fe4e
	 fjlpRB7c20g6tVPUsXj3/iViVHavo5qufVnZnVkOQ5/omJGPCHHnoh27+74LA+a30VP4e
	 5iYZIlq2tlXneQHF2GrsmIdjyYKCdCzfjCOlChZ4UD2/+xu3bJnh+sQCgIl5fxBUpOVJy
	 Kif63mhRRRVqQ7I46B9eaBoJmj/oY7iJZXrLTy0WhD2d91Tj5R5U3564V6ul4qqB04r5I
	 mNzoQZVWjetMbvCIG75TEw9S2Y/ZvVCGoGPUVYy0ZQKN6Y0o0deXnmZPxQBwrV0YSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qcPSeJWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA90606A322;
	Fri,  4 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qcPSeJWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727651F000CE;
	Fri,  4 Dec 2026 11:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383639;
	bh=VJ9Q18fynfh0pBNh7ok/VXS9acVEP958aFKCnCN8bk4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qcPSeJWjEc/49MeKIcepxYpvnH5kHqXfud3PjqDYC6yxSloQVGDncHps5HmsWRrYY
	 IKwcueuXsjMQ+GnpSO3teps/Kw9B+54B8bG+Z7QEmmXgGVVtxA0N8t4SUNVs+UQY6E
	 eTnbvlXFG2DnA48mP/cCFUgRO55FNh0ZX1BrwH4U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 308/555] bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
Date: Fri,  4 Dec 2026 19:05:51 +0900
Message-ID: <20261204100621.159868454@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 9abfa0ad4f7606619586187152a0479efd306b13 ]

The socket can leave its map and come back after the test of
SK_PSOCK_TX_ENABLED. sk_psock_get() takes a reference to the new psock
then, and the work puts the old one that has none left. The new one and
its socket are never freed.

Take the reference that is put.

Fixes: 8259eb0e06d8 ("bpf, sockmap: Avoid using sk_socket after free when sending")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-46-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 6eca57da3cff6..d8589771a504a 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -690,7 +690,7 @@ static void sk_psock_backlog(struct work_struct *work)
 	 * before sk_socket freed. If refcnt increment fails, it indicates
 	 * sock_map_close() completed with sk_socket potentially already freed.
 	 */
-	if (!sk_psock_get(psock->sk))
+	if (!refcount_inc_not_zero(&psock->refcnt))
 		return;
 	mutex_lock(&psock->work_mutex);
 	while ((skb = skb_peek(&psock->ingress_skb))) {
-- 
2.53.0



