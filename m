Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444604;
	b=WhDrc1ya8v/b+hVOtowuNf+DUye53vjGi1sS8K9kWJHGIhFZtrPKPfIAYWhMpnGzAX1B
	 Ku+dZ3e5J0egdB5xfRGJFPWC8MEB69mE8ebCmqJOTbbMY3Z8QSJtM821iwjo95Ol/i1SU
	 NaZi8/mKYxZD/2T7czJQQo/BmuI9zQd7T3O6Yy7uHCWbqgSRWo12OPgwSfeCuNmCw2TNm
	 gzcgdOo9p3uH6E8RhMc22i/rqfSAQp3wLBp/v2EtXMaclSWDhVkx8+fCKeKnqwNBs5wLD
	 /SzOVktX+z2HZuZJ/xS5Czg4C/2iVpJgCzl6QYoDc8yjZqkbL+czJKnpJWjFHybNZkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+nPaLeNdJmIV+e7NTcqoShza7+1ZAmb7gI3uzZ5GvJ8=;
	b=lD/VShEWOvMmJ4eS0uNJekTbXbJhJJ/qChSIAQ8V9ee1wSGwug3cA38KXdGHOEiol/Yi
	 cea17aHHOAeaHG6yD+rxr+kMOAI4RJBe7LHIL01IVR2hC5RXr+UxNOdCbwIlPcgEDN4XB
	 uzSEbGDlO6iysFlHKYQZSg5fYptjAtXyMsDxOVJ3HzobucVoL1ejee1wQ+jEAMZxHMTwR
	 ZQuzs+gA40Ryu5tYn826gFl3IslQM/z9ke1ivw1SBPlQR0H+WuA0PFuyFRDQV211Z0Wct
	 6r2s91EaQZbO6TGnvXq7zM584fgbmNN+F0QfNl1DnrchWYaxRfYyTHpE8ExgCBtRdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZVAboVnw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5809D606A324;
	Wed, 16 Dec 2026 18:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZVAboVnw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692791F00936;
	Wed, 16 Dec 2026 18:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444603;
	bh=+nPaLeNdJmIV+e7NTcqoShza7+1ZAmb7gI3uzZ5GvJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZVAboVnwt+XU4AJFsGLfJ5s1BYuHB0q0XaTeGjQlDmlF0w7XWKOwvLmgqTH5hLqEc
	 xENxJyTS7t9lP8kakaU6gf9hLLFGgD0ZUuLIJRrR2xcSNhaIs6S8cRJjOoXZKrDhO2
	 Yf1XPApOasDib8yDNem11ytpbjW77w/kOzqkfs94=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 160/540] bpf, sockmap: Clear the resume state of a stopped psock
Date: Wed, 16 Dec 2026 15:46:57 +0100
Message-ID: <20261216145250.577588481@linuxfoundation.org>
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
index 5d5fa36429697..8048a347388d8 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -662,7 +662,8 @@ static void sk_psock_skb_state(struct sk_psock *psock,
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



