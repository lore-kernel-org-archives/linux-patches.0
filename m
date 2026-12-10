Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911897;
	b=J8dPJqEjcM6J1xU4vfuBVsXlWxMg9nUtl5oPu3r8upHjvMQLPXMJiMpuNrC9fAVe9/35
	 BE7RUXg6JxT4znLx7I8NilMs+Ai9LhWLAS1XRu+5YZGTMcP7aVLcvFXTSD8+DkeMlMI5z
	 HtQxsMxN43WteXh/Ke33/vq9vc04XDwGi9+KcAZaeXS4X5aI4c67a/hXaAv1rmLKtwUpm
	 eeZ7n/C45BRNOHmZOwcazltcdFHbnkCXgYcF1HvKrr/HEc5ge/hRQBXFfTZxvwxTIyZUZ
	 mIjwT8bt9LozdbUG5k3YQ+z6zAG6cj9/1WJ1Ko62OEuCCGq1NpZfwUbV4chLFLOdTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AxRna794JEkay7YBN8CRRMPGEDpJOxsExDDaGNxk65M=;
	b=CIR1ad4C2JtHKQ6OA79qEaPC24G61cQ3369TQDnmrXIR9gvAoVjzMZPlewfFc0j/SSiX
	 RT4nBEJpRScJlRivP8uZypXUtDUVwV1ttrrh3CZab0y4xX4mT5BkGiWKcCaPOeiVAITOy
	 pObA5rzHAtRg0D4a3esS9N7jSQb8KpjblNOTqsB+nlIyP8vxIpQynbo4WeIau//l7P3Yv
	 VYAYneOxHvanMF4Z8brOYERnDV0XeJBSxIOYS1MTJHEcGS/GGjyMPZyNPkEmOo+eEy0Jl
	 SPLWfdAMOU2B3rsLeLHdWyGsvkw43f0TgkOv7YTraFScQsM9Bm0TRw2xkbYkg8HeVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b4cSntUj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33FD606A31A;
	Thu, 10 Dec 2026 14:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b4cSntUj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037501F00936;
	Thu, 10 Dec 2026 14:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911897;
	bh=AxRna794JEkay7YBN8CRRMPGEDpJOxsExDDaGNxk65M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b4cSntUjzvJdEf+Hefd8NPsIWlaX6grSgP6y/+RBGi8qSckWx2KUYwN9hUW++A/Vq
	 zP51Y9VFTpxKytqnzBhnqD4EM4nKd9ose/EGxRPSySg52eoMfZu0Nq8J7LWW+c4IeX
	 ANekCfkY44EIAbN5mWEqB83dPzbvAgkqgVHLl0yg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Wentao Guan <guanwentao@uniontech.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 122/588] inet: reject unhashed sockets during timewait purge
Date: Thu, 10 Dec 2026 14:33:14 +0100
Message-ID: <20261210134035.199103868@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Wentao Guan <guanwentao@uniontech.com>

commit 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/inet_timewait_sock.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -344,7 +344,8 @@ restart:
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}


