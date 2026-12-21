Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870072;
	b=OCievqDHpg9hNcVy7s2rlQoA1VT486XyhuoxUqGdkGaGPapyLQHeRcL0PHLNWsBeFepj
	 DnXvzJK8L8pxrFtH2tGMasDjZE4JSeKHOFIc58DUJwXtcCdSDEP3yy5WLXTWw/ajOObV/
	 YLH/LSuBcMQy3kxIIwF8PUEyxPtAWwE4Ru86lMA3+3HZijVYJJxsE4V/cfZURDVtMm7oG
	 xbxree0Cph7uU0zZWhkwT4KY3vzW6g0jaAc8WtL0vG5w+wbPdDHigGIxPrtzPc6w6CSt5
	 OBMmhZU/6P7kydC7DiDB1139gO7rKgMI/snZgBB20aetXEo+WEWa0cFIxpH6/n172cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSnBLcJ1gkwHokWdGuV77m9B4CUcnZKvfAbP5J8SM1k=;
	b=wEdX/Ogx+nZL97R7FqGUkchCZRgbOs/GwekAC1yM4DS7MXoCaGeJVcV16ui64p1WZLeH
	 n7qz6FjBzc/ZJ+xfWbX41F4JCduVZx7Gnvdp4NMwAmScfSVYQ/BYwDHgGdAnQCrwCQ3pU
	 zwB4HxwRhFkp9dC8l88O3PJyjL5Ter2YFyEFmnnkRLTRBsUqWiDl0Ws4xHlEp1oCbkMPr
	 C8pcqoB52kQgftTmMS7YrSJtj6pbMhdh4Bau7qiSzN/6eiXKSysvT2xKNsbhM5QFbfvhX
	 uLNT3y3nsUypwxo3DRZltEpUPqCI9ETJekzTk2C2bQKViaaxPIm+zq9vvtFiBH4oWTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wcSzXK0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8BF606A31A;
	Mon, 21 Dec 2026 16:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wcSzXK0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB6A1F000DB;
	Mon, 21 Dec 2026 16:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870072;
	bh=PSnBLcJ1gkwHokWdGuV77m9B4CUcnZKvfAbP5J8SM1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wcSzXK0fvSt+ZWXobTPAhRR/AS83DzH6IckzbY1u0km7LbEZNG10Dwftedea2eAaP
	 Z+rAsvn9f3GYyhFoVoCNj8VBaVG2TRTrKKrrMtDrAq0OHbs4bhgzGwl4ahpwLRjwm1
	 4jihhQHY9LxbqUNPNJIukArzM0s0EW6L1ejShAbQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 290/336] tcp: fall back to a copy at the folio refcount limit
Date: Mon, 21 Dec 2026 16:53:51 +0100
Message-ID: <20261221155110.118296575@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 165445225ae26ecacad0f43845006d4ac35f57ab ]

nvme-tcp corrupts data on disk when writing a page that has reached the
folio refcount limit.

TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
fails with -EFAULT, even though a copy would work. nvme-tcp then gives
up in the middle of a PDU, and the target takes the next PDUs for the
rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
connection.

skb_splice_from_iter() has no socket to allocate from or wait on, so the
fix used here is to switch to TCP's existing copy path. Zerocopy TLS
offload still gets the error, which it needs to limit its own page
references.

nvme-tcp mishandles other send errors the same way, and that needs a
separate fix.

Found by LLM code inspection, and confirmed with LLM generated
reproducers on an unmodified kernel. Fixed by LLM, and tested with
the reproducers and existing kernel selftests.

Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
Signed-off-by: Chris Mason <mason@kernel.org>
Acked-by: Christoph Hellwig <hch@lst.de>
Link: https://patch.msgid.link/20261211172730.32051-1-mason@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 149d91572618f..612aef8b69298 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1335,6 +1335,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 					tcp_mark_push(tp, skb);
 					goto new_segment;
 				}
+				/* TLS offload needs the error to limit its own
+				 * page references.
+				 */
+				if (err == -EFAULT &&
+				    !(flags & MSG_SENDPAGE_DECRYPTED)) {
+					zc = 0;
+					continue;
+				}
 				goto do_error;
 			}
 			copy = err;
-- 
2.53.0



