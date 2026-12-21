Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869287;
	b=NpP1ljQsclqxyulto8uBSl/OE8Vcn0eEWhmg3u6QI42+Yy7yuqsQduOjnBjooyJfObby
	 W6TWoY2k2ikz361fjVzfLOHDXEOVWb8/I8a/pAfrfKJXBVbfyNORmyjLu5eCPWHDzmK29
	 TWoxL5gQ6JsAFdZE7YwfxQ4tPW4kp8mfNc9qDmH4p2sPGMjkGMPsCpHftQ7R1FuVspnHW
	 nS1AB1k24UFEuTmuLdDiVenj//iE5d77Uh++lhDwFIptCCsUFfaATX2KV7SODSrCFjh2M
	 9hdqOVBgwa55vpJd6UVMoqfmvzhVEQjcnqOHDLDGOxWoeag+mhIM3Sy8uiNfL1L2Vww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V8Q8UUKjYF/Wpl7R1VVV+l/6uXPlZ1ETA3LGIZGMgn8=;
	b=QfyRkTcM+J7MdzDo6Cc9BpP++RY4CqQdnI5ntu35qvw08K9VZVTOk27lqci38P9ukDdS
	 LNsijP5LOQAuCRIcXpv11VpodWkZOLeKvzDKYUB83c7aTNa1Jb7Fg/dUq6lCGoePDWfYi
	 R+wb7udGRJLUF7SdBcnxsNoPmcvzHncDsEmNfVwy0Ci+N1ipRSYg6a4vPGdpFmpGQIwrm
	 AbC1dX6V6XVap2JEyqIr+7BYWNgc+QOHYkUq+Gd2yx6J2wWfvFywUx7JiL71kAFA9Gmf+
	 2tk9Ft9TFBK7kaUv8UUCpMLqYL7wVKK6+UEPsaNldeQK/yUR0j4lo7q8J3SKMkyrfsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pCRBI7uK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FE8606A31A;
	Mon, 21 Dec 2026 16:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pCRBI7uK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31D01F000D9;
	Mon, 21 Dec 2026 16:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869287;
	bh=V8Q8UUKjYF/Wpl7R1VVV+l/6uXPlZ1ETA3LGIZGMgn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pCRBI7uKYvYW1oUBr8EbSgQx+MjBjgMyjjp3nUkAuWtKeNUoNGHgj+CY5qwGi8sFi
	 WreD4KQg/4CbIdOtQ8G7qiZ2uFwTmbA5K1lW4Yc9eaWDn3XdrRMeeQx/HqRmrrhbpN
	 NVsREpCryNOw3+ruYWzih+ZSjNxhoIrATFQvhpOY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 336/359] tcp: fall back to a copy at the folio refcount limit
Date: Mon, 21 Dec 2026 16:53:56 +0100
Message-ID: <20261221155113.828777899@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 42132bcc5da1c..1770878803d4b 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1372,6 +1372,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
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



