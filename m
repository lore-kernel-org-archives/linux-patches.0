Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440861;
	b=Cd6KeWrVzChNHu0Wf1JncUFD+0O2SITwAtdCB2cWnS+RGpn64A+auDZemIqk4vVPG48d
	 s/+bMwAQ0uhucWQ4zPDljWnbJry1goU5dxfWbZqYiZtCWMUpF58v5e9LAM0GGbwvw2veo
	 Tm3SDLVWWJiquI5qPH9zXaClbHarzo6KhGO0YIRveQvtEEu0CiFy5yo3WC/A98dh4Hlxp
	 y56ydW2P8lqTrrHEmSBv5B2DxSNS2oDUFJw3quTo4LzqtegY9a8OETq/Z22LWB7KHBJuz
	 IM5/yEgNSThv3zlYd5BWhuAm7C+4qSvmbXveDPyXDH9tq8ATzPNEI8B6NAG/TJJ6qlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xkz4cIp1XGtoG4meK/gnYFdFt5j4LP7ozNltUw0klmg=;
	b=IUzlKJwtjyX8rwFdyKwMgEhO1+K+7KmIC9SvMxIln6CEHPn+YaL6ZE6khuwPEh4pK25U
	 H5k6pVgJx0IUSW3VCh79G+WYMMXFb1ZioPwMDiJeRJa1ucH6wZ9oc2kEjch+J6YEe3QYB
	 Mp7OlNDlcnzNYeBzi5pOi5RHqfvHiW3Gwthq3p9n66+h7AJiOFxcT7iXmlCUfz9HWS36j
	 5eZ5JaSnZ5IdjgjYeyZj7equYWKjILnL4F5ExhxFBVjgubOTE3DmxRU0cLoOAsdmYgoih
	 296DnW0pMo9lZxOshfrobLXc8adoqDc3ANIwAM0+1RKLxihCkDsGKHrg1fA3HzummMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ewkC9rV7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC26F606A33B;
	Wed, 16 Dec 2026 17:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ewkC9rV7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CFD81F01562;
	Wed, 16 Dec 2026 17:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440861;
	bh=xkz4cIp1XGtoG4meK/gnYFdFt5j4LP7ozNltUw0klmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ewkC9rV7CT3+Chn7c9Kvf6H5xhfjJMQcdr9sjcUfIzvGmnKQ2ZgUd3Y6fI2QN6PSq
	 fpmZtlG9ZEvOg6UvYw14IcQyL9uBRzFgVaeAC1zsAm1l2CA8wCqNgKRFSdxjUOoD9L
	 jSw7mewFO/bc/LNSWXFCRsEyf4V1MObrL2g8feYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 218/747] bpf, sockmap: Clear the resume state of a stopped psock
Date: Wed, 16 Dec 2026 15:44:48 +0100
Message-ID: <20261216145311.706314017@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index ba234b946c311..19539b822885c 100644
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



