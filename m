Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433443;
	b=07kFLAKzxDT1UkZ8pu69e5mXwDrCyBlDcgbeTBXH5E/0wpvaQlHPHmqx7SNpD4H8CTyO
	 mhltWUlJ2FuCE4vN2tlVYrl8vA8BtKKqI2tDm7GrqwAzmc5dVoIBQ8MjJ/e8/FdX1d8zU
	 9lo57gONeJpV1U7WAEX4mQsTrFvIHk0xh/oyRYOSNhxS1MK71DTMhu0Xdu2IXVOnBhCpT
	 CprcHjZ4kh1LgvgLkQ34swYKudx8DO0PF4xk8e+YwgaxdfPIEyxB0CfiLnUjw1pE+LwV0
	 kMVwx/DWoKJhv/uC1aWNHfbp+4hmaoBBSMhW3KYzFCd/sown7Qi/PHfMmUEq5J4wOsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IIgPqt4/StvWLRHvg9lQMj3m6BqkbQahJ3Kg9lEN0EY=;
	b=z86bQ3dy5GVe9MDm0oR5V0DC4yEMuegYUEnMOtgHmac+1fpYY1TWikXGZ4RALMCm6hVU
	 CMJAOpmH5+SbJb0wP0+I9+Wmu7Tfkz/NahEboG5FV3EbciW43mFXIAMF5ngwZR2H9bSoZ
	 mcb21PMrUPUY+ACTedzge191d0YMAbCYDfgvKbttsOEnNbZDCbsIO7ThCQPHEYJ56VQiN
	 Lo8k6OtKFxJL/afz/+XZWe/26tiKEpJfQMzeRwTsBzxFKqvZdWS56f+UrYJYXcptSr41d
	 Rdp6zLM4jksHjHGPhkZINr5yMX+U581+nihGN4N0YzEAByOhG7v7tAtzlG7bttUc3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hFdjHx4v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42013606A31D;
	Wed, 16 Dec 2026 15:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hFdjHx4v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941C41F01566;
	Wed, 16 Dec 2026 15:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433443;
	bh=IIgPqt4/StvWLRHvg9lQMj3m6BqkbQahJ3Kg9lEN0EY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hFdjHx4vMHVJyoQD83Bedm+o93FuTtS8qdpxNdiodNKH17ih4NQF8EAkjJ7spjDQO
	 Yo9UsHhX4lvkIZly86u+x9u8/cWeDCHwsmcuvdUZiM2Sc5haShatiPnSvys24msesx
	 ZCm6UbeA/ci61uz/BTgpCvDKYYpTWUuYlzyFqgBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0207/1124] bpf, sockmap: Clear the resume state of a stopped psock
Date: Wed, 16 Dec 2026 15:39:08 +0100
Message-ID: <20261216145347.709143720@linuxfoundation.org>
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
index 0a0d807b17008..3c655f92de3a1 100644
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



