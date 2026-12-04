Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386469;
	b=O2AsFC9z5UeqA3muqyjBSlaF4u5ixKGjbAovyJ8yqqmM6KAcMmKIeLjmrIkvJi2qH2DV
	 pwIdPiK2go+6pEi7HBjQE34bIRAEu7whRLpNiYdbK6YEBYUJXhTJIV8B1CO4pIrzs9o6u
	 iPRo82jY1gw624K2fWaNhOXbK0xIA2RjrqewQbjVSKMfjFyUF5LodsVqkL/n+Q5BgNfPA
	 DggK+8SPMI6DPH3WrdUX3Cbg/sCqkSYqacyC+5CtrHYh1zSC7jRWBauEA7k9xkLkv/Q6Y
	 6wF9FuZMO/CDXrlYo4NyTrJurHHwRaQEMXqotPyZNPS+SH2U2t1UbUSA3Y5Zv0rchog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JtDwK9tbfJVVGNHj6FUsrcXrH2bMKKR9YpjOR/BSykw=;
	b=3RlUPB8XlMypBIYibvaeYdFcgUaTSZ3Zlz53IKCOfkFM19TLfiOTtRbe+bKJJOKJEdch
	 Yo8umWjzlZ7XRDWd2AMxYVZmiPemi0vA5C+CUC528VFZGpzDOHcFsufTemCqPYQ0Z8CQg
	 dvWG5JZTkA9wCiTpKtdUio+MNpeyVE4tpX5LIi9tPc7TF4IJF1dVR0TK1addeAIM/3dY3
	 QfbLMYLUWKMFbnDyuHrq3R4x/3clPHBKZIktrqjjXHnFWx18aJXi9S83A8YGpvXTS49dJ
	 SO7KybnP2HlLGWEgVdHooGYahZM2o+OkEYaPW6JXmZY5zJ8GjSXjAXWL51FZCGW9kYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AZpPhKCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674A0606A322;
	Fri,  4 Dec 2026 12:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AZpPhKCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97881F00935;
	Fri,  4 Dec 2026 12:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386469;
	bh=JtDwK9tbfJVVGNHj6FUsrcXrH2bMKKR9YpjOR/BSykw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AZpPhKCTOED0YjKw355kWupbABcvXvB+f3Lx2cUxoWNemW2+sZDSVGThItstq8CYe
	 h29Mj2VIzx4KOQULf0UcRFZarwC3TYDLsVtWdVrw+AnpOfIdgOg8K93kUHWXOXY+af
	 j9lEWqTbw5j5IwLpSHw/+tvXQCNHi/PGsflPz4w8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0975/1167] bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
Date: Fri,  4 Dec 2026 19:06:42 +0900
Message-ID: <20261204100727.587054563@linuxfoundation.org>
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
index 819a289e4bdd5..3791405b49acb 100644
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



