Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444209;
	b=hxlSu450WhbEGYqq2iiRnI6MNmIQQvG1Y7UICIBJ5ByponQHPAMGT5PCKPylSHBNRVs0
	 supjOo9ofzRkVvm+iCUFk5GQsdz98D/sJvryrKnAEV98iNWfnCe7HM+dnvLLT4XreA+rq
	 ieH31hCl6N+rRoj50b1p8ffbOJomAnycfFLiNart2e1bUjYHOOJnecnoOWse8ldSlI1Lk
	 U9QDPlm0I+Aq8QGQNXHd7/6HxEaIf/BCd2smZT2i5d7mhyQTYp7SfLLsQUpnBcbqrJFPZ
	 1jx3nhM/l6J9qwr8kpQ5PkWo9UF07kPlJsew7l5aVvhSj274bY36RndW0oRyuyiMRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5uqsqnuZXXhWdsQqhH2oXpc1n5agz8EIYAuUKGc1Ry8=;
	b=D0GXgDa3BYQP6aYundGdS+QMQ1Haukrkbvj/BtXFPA02FjBQI31PoVwXfD62gQz8Dxlg
	 P7LNw2NWUclzYSxOhXl+EGgFJwu8HEdbLSv9a/6ygO62Z3jWHbMCGhY2D674Z89GCgVKQ
	 ed87PRR7jnIgiwF7Y+B2MyR51Oz5UEqvJQhc4QFqHiX8+yuoPyuGqqH/p7VLPhOMd0GoR
	 kSDOenj6UbvnWxEu2Sjai1X/uEvWeDtgdy+iL/T4QaeQxRzdF9aIM1rzuKVmH5v8/t1yN
	 tohL7TyPvUUXdBFmxl8tCqc82GXRSOCGK84cH7+nG7FtSogfi9MkEmmqAbz9c8DyJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CezMR7/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F953606A69D;
	Wed, 16 Dec 2026 18:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CezMR7/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6031F00936;
	Wed, 16 Dec 2026 18:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444209;
	bh=5uqsqnuZXXhWdsQqhH2oXpc1n5agz8EIYAuUKGc1Ry8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CezMR7/t3ohv8gw4D5MOzE+QbpdPm0wGmxP16+SnO7sOyyekbbKbm/2lvhlAKaOB2
	 wn8bG5lHFXlTEeUrSzyuS06VLlrjpcP5TAWux6gUPaIfWwsz4EqXDBq6kogVbLcN0W
	 hl5uOHDHHeIQVvwh/bJAGdVgRmqp1+F7z2mEcJuI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Wentao Guan <guanwentao@uniontech.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 031/540] inet: reject unhashed sockets during timewait purge
Date: Wed, 16 Dec 2026 15:44:48 +0100
Message-ID: <20261216145247.079153976@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Wentao Guan <guanwentao@uniontech.com>

[ Upstream commit 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea ]

A shared ehash can retain a stale pointer that is recycled as an
unhashed SYN-cookie request from another dead namespace. The namespace
recheck alone accepts that request, and
inet_csk_reqsk_queue_drop_and_put() can then operate on an uninitialized
timer.

This is the inet_twsk_purge() counterpart of the validation added for
established lookups. Recheck the nulls node after taking the reference.
If it is unhashed, drop the reference and restart the purge instead of
operating on the recycled request.

This was found by review
commit 4e2b3ef19e0e ("inet: reject unhashed sockets during established lookups")

Fixes: 740ea3c4a0b2 ("tcp: Clean up kernel listener's reqsk in inet_twsk_purge()")
Cc: stable@vger.kernel.org
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Link: https://patch.msgid.link/F92442AF3AAD7C83+20261125023123.4185642-2-guanwentao@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index ed4ebae379cb1..aaf4c012d4e32 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -313,7 +313,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 			if (unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
-- 
2.53.0



