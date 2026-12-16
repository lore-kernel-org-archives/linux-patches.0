Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442810;
	b=s/Hsu/aZF/NZp09eWppSdewprlG6SiQEPAUg51/ifrFHbhhGe3RiEH+oDPnp/h4WAbXb
	 eWVknP7K2GKjWu4rXuCbqcnRicknk+5pK7fCypA029UoRg9gMnVyDFotVHJ8y5Ue0Tgb9
	 ZBsEoE2kKl+IYnoJJPlssO7Zba7QVVZOBFagya8Iw06iHlpVOBZvTwvRJ1g0byKmxH8NE
	 AyRpeI5kK0CQfuxSp2MPmalRZ25OaBoqp4XLno5RkO2+lwHLErGW5raolGwZxlQXwdmdl
	 DUskTERB55f6Al5rdhJGd41zA/ZcevgAT5IyJqHKeKxOsMwudeTm72Y//h6xuFm59mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EkoaK0qaKsUiTKiI5/lZJjqMDd8NgRqs1416TVDctLY=;
	b=EjikzquMGvZzdT7wFhDt1pzZvQRiBTO0coF5bThfhb2tpt/zneelFURtw+dwOd/mNIQ7
	 0G3b045AVWiYuHFauqkBTaTtkeCImMuuz13YyuCc1uCWc7Haz19SHHDEsC0p3tYEXVWbc
	 9s10PCRrhOBhUUz2w03ClU+qjZepSHDMykI83+Y7igbnLwWL+bo9g3+ot5fyBpH2jnvTy
	 PXvDe60FL8KyGvMJlCkIzJUgrhFHkjHi8u6Y+y1SFH4uN9G3QSqh8fE5PKVNSoWCd6CSe
	 ygO1bt+tnm4Ae52KlthlUnQSU9PrvbFyyn7Pjz2lcCU1416mCXW8aX4kSWDiOlHvUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQNF0Kjf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8323A606A31D;
	Wed, 16 Dec 2026 17:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQNF0Kjf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55B81F00936;
	Wed, 16 Dec 2026 17:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442810;
	bh=EkoaK0qaKsUiTKiI5/lZJjqMDd8NgRqs1416TVDctLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CQNF0Kjf7+Yk1yieRFEVwweU8tns7v2+Jejge1LoTZawL2lE1xUHZX7OcSLCbS0E8
	 2E0Ic0uF7TG7tCKIpmhVZZEM217+fj670Kqy+lNhm5jJkBwWzfnI4DzBv5I2Ban259
	 34sjUGSM2bPsSthKwdi+CSp4OX0VsRzBxYovq2aw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 170/631] bpf, sockmap: Clear the resume state of a stopped psock
Date: Wed, 16 Dec 2026 15:45:46 +0100
Message-ID: <20261216145258.675840157@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 51e0f3d60be57379329b4933a1d63bbdbeb8b99e ]

sk_psock_backlog() passes the skbs of psock->ingress_skb to the socket of
the psock. When the socket has no room, the function saves the length and
offset of the remaining data in psock->work_state. A later run continues at
this offset and clears the state when the skb is complete.

sk_psock_skb_state() saves and clears the state, but only while
SK_PSOCK_TX_ENABLED is set. sk_psock_backlog() does not test this flag for
each skb. If the socket closes during the loop, sk_psock_stop() clears the
flag. The loop continues, but the state of the completed skb stays. The
loop uses this state for all subsequent skbs and sends only part of their
data. A closing socket may lose the end of a stream, but not the middle.

The state belongs to the skb at the head of ingress_skb. Always clear the
state when this skb is complete. A stopped psock still saves no new state.

Fixes: 3b4f14b79428 ("bpf, sockmap: fix duplicated data transmission")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://patch.msgid.link/20261102072112.4160195-6-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 3b7cd9b4577fb..7ac65c75dd780 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -664,7 +664,8 @@ static void sk_psock_skb_state(struct sk_psock *psock,
 			       int len, int off)
 {
 	spin_lock_bh(&psock->ingress_lock);
-	if (sk_psock_test_state(psock, SK_PSOCK_TX_ENABLED)) {
+	/* No new state once the psock is stopped, but never keep an old one */
+	if (!len || sk_psock_test_state(psock, SK_PSOCK_TX_ENABLED)) {
 		state->len = len;
 		state->off = off;
 	}
-- 
2.53.0



