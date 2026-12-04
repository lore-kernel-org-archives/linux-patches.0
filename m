Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382225;
	b=xz6biIQODE1IIuVvccageFynfaizE2SdRj6WbIpeKN71cL2qMgWrBOGI24Ki5TNlz+rg
	 QHYV6q3shT9s73C9o1J9XQEZuRDaIP7wzqm2NJz8viJXe05gh7y3qhY9XjG2VVDV/neJT
	 KWmBjjyaW4WqX7vut5JCmx2Q5a/doahPLnRRrLxxKiA433DUoNQOCFgRSwItlg01XYf+P
	 JjQB9psYoxfa7zkgJRE0XHuqWl58LEH7n7CsGMXg3/YgfrpWAJby4rZpcw5RDqCJiM0SB
	 4AXwwbisU1ZsWFJ1RjuUnGi+MAafR4pSMxxuXPXHEdvrymYSZTjNG4HoFxTSMdFADdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fB3gzgsRDh3NnDoQO/o+7Sc2sadI4DwXLY1DtceLwsQ=;
	b=vsZKQ8fKQ30cLy3INjEZ0kAs0qaFVjo2El8Q38h5k+pzDVdXWrTkPHmYmgtcjPs5IdzI
	 w7V0tFx+88UmwmR/6YZUPnOr7E6G8qyoV2f1KC8szs3+/O9nglhTeaKK4s2cZfoiGaZHw
	 BuWGdKDQceAsZXsgCgS4sFZh+fx0cg48nA0edxZtiTFot5hjfN9jcotasGf2bhqU0dsFg
	 GfHZFvX0Quhp5rLBSdpUpa1P3EF1MQKIkj0FYpp8O64j0RO5A+H23o4OPHbVvCPwE5aVW
	 TtgnfO6PVOeUg48L+LjZQCJ+UAjHCN92B5rD968gTO8+n2v29LiXuhFjLtgQZyuJYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNVnYprn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909C5606A333;
	Fri,  4 Dec 2026 11:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNVnYprn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08C2A1F000C2;
	Fri,  4 Dec 2026 11:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382225;
	bh=fB3gzgsRDh3NnDoQO/o+7Sc2sadI4DwXLY1DtceLwsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hNVnYprnfGhEto+/5ckemBKL6vdukHi8b9Kx4my7M4EdxXZXxMnsa9D0SugjCj/Hq
	 lQwn1510dT1MNSKjF2bJ+UVEFs83z5/uOPETeaL7Lt3hW36QqNB/Lz9lm62E/OG5X0
	 3nlXCo8e5LX7+zxlDvOboHAD2TyUnpbjREv4AAPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 321/703] bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
Date: Fri,  4 Dec 2026 19:03:40 +0900
Message-ID: <20261204100636.316792918@linuxfoundation.org>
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
index f5c12ef68675c..9cc738b94209d 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -691,7 +691,7 @@ static void sk_psock_backlog(struct work_struct *work)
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



