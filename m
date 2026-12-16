Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442424;
	b=MmD2nxhtv/ZvcSaJcWH60E3qk3TSb/8Q3mt3dzRcX0BUzvPZ8SvEaO2kulqTW6XJMK3F
	 m937zC3PcMWYmN1u1bJlldWeTaCGfWqAvmppNGn8kPwpYqty3Rsxe3XykrnCP8J+joaML
	 iSZ3eVn6fEJVXfwR0y1xcSliFKO2DGAQ0L0iS7YOgfbOrO49vtbCt8IKzC795Wvt3LT4n
	 xw20jYQSJur0ICgWJhlqVETaB4yYlGaamkFC5XiwPS+9JAjR/FBVa2zk7oki4dFn2kxGE
	 8xMP+dyAmqBIANUWVTvyiRy4DNWfpUhixEh2bdGn7MFvIVasNXj6UjQkjTCoU7oZ6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SsfgDzMtmeSbUGP/gkWV1WBlqDdgE0s+iq0ulf2NlCQ=;
	b=5Jf36UKigyq5hG7K+wwE20oLfy/SG49zQM2mhvkelMRirJlA4WSZjyHTfl+jOK8xQbvP
	 u41F6AAAG7wV+0tlKtrSeFP6+RFiG8nM8up0QlbLaY86/HIhQfcPm3iMX1VwK/X1ioXTS
	 MPy1zMwZwBDahK6VKeJhsRlHEru75NF4QHST21JQDsGYlbFlPa2BEN31BMqjf2XrB5P6N
	 i5i1L8CwXlNX+GtvpTUnyPbOmMPbBE0HtgkYv3zpStUa5yU+NsJDmH0ZwbOPNk5i4COQd
	 LJsDmD/DPiUnzYGtVSqBkozJA0Z1XTnPaFGCzrjPx0zuq1nbBk9gkM3apwGmMGfJ4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHXbwvGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2060606A31D;
	Wed, 16 Dec 2026 17:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHXbwvGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE0C1F00936;
	Wed, 16 Dec 2026 17:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442424;
	bh=SsfgDzMtmeSbUGP/gkWV1WBlqDdgE0s+iq0ulf2NlCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RHXbwvGxBuUx/udHLe9Ov2mGg6jEsxl1wHRvPdRW1DjlrsAWqFFuRkOI5pEOqnw6j
	 BRYJcjcXYZZh2N15Vo0zV0acMiFXIsyXo07PWzKVoLbtQvKefLmsWOG3At7z1+2DSE
	 wTqnkZEGGaTA+dTisJ0i+44V5tFRw3b8e+hLkw9A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Wentao Guan <guanwentao@uniontech.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 031/631] inet: reject unhashed sockets during timewait purge
Date: Wed, 16 Dec 2026 15:43:27 +0100
Message-ID: <20261216145254.759157347@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index fc961ca4c7c2b..79697f30e0e41 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -310,7 +310,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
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



