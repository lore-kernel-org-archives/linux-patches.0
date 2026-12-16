Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438042;
	b=yFALjtFht1NU1mkORpPN2T4hs/xjyd1NgSgEATMvxtAHpAy0IRX9EreU+1gPox0zr+Cw
	 PjaVjgGZJBivHXoP3yZYrhFBETnBud2J/Zxmp9XtCSC9GnLmlCQeIzlfw7Ojyv+4vu0uR
	 plKRivml6/vu0fpvPo4TCgUhqsSB0KwPMeSUVp4Vb+z4B1fIE6KnceFsIvWVd5XQKv2ug
	 vbRac2jA2/YZhwBBF7z0yLAnYQ+HtVqpkpyw2qTJR3aaBfIT4wt30RKrXd53D9K1ydEW5
	 MkMKPgb+5bzNjRKmB0lpKSO0rFtDKfLmjdiiPlcBi6xprADgAyZ9E8n5sQyxgtmw8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h7aiiUXWkPTikZszxpanCLVQK7iDNKupDzROFPrRKGE=;
	b=XTJ2ubDjOn00SV8zMSYx8YEVi63u/KRs9yrxv+sMMiR8Tw2yys8caLSJX9SFUriZiIny
	 I1nK2cWvjwsStxLKLg0cILonzpOFrgBK+eHsAXh1k8/ERNoKR7DlM0+BlpLVIC57Pxk1d
	 mFZnzuRU75rujP8Hc6MYsEQfbpz/hpowyW6PL2+qyG1X97Wh7bPlDfG/yVv93p8F3C9pb
	 Fper52vA1l58A2LzQU9/weQnNRqTOPHy/u1YF4sxSa2Q4nQPYVjTTky7cfWUksShgX3+Z
	 0Tvc6JcAgAfYVdLdvOUiWDHY0UJYDei+Aa6YaNh6eI7cPe/0r8Vt6ACLSXDPY0BXAFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0e/4ZyM6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14B0606A31D;
	Wed, 16 Dec 2026 16:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0e/4ZyM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BFC31F00936;
	Wed, 16 Dec 2026 16:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438042;
	bh=h7aiiUXWkPTikZszxpanCLVQK7iDNKupDzROFPrRKGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0e/4ZyM6feOP1h4SiwbxSla+Kb8DgwszHk0pWaZOmmgx5inpiGTmghR/xunaVvRHj
	 nl7yCfGuUXlWEtY0f8iwiootCLTycxw+Fu0V/89QTKe7HePyjUf6qXIcfqcJj1pCLs
	 lSNh57FHESHv9wexjYYqBiDeetQLx3fwv5H4+cQ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 202/986] bpf, sockmap: Clear the resume state of a stopped psock
Date: Wed, 16 Dec 2026 15:41:01 +0100
Message-ID: <20261216145334.321142861@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index f2fecfbf68ec5..a40b1eb430f72 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -665,7 +665,8 @@ static void sk_psock_skb_state(struct sk_psock *psock,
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



