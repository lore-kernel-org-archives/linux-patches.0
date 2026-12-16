Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433474;
	b=JhNbvfNgH1fJwIN3ZLrD8mZlmjQJsT9Xovy4OqlEVrJuLCk5uIX4T3CQABD0hbcZUj3a
	 IFLMcckYXhMfXxAb7MOOQRBlW6oZxrCMzx7r+7PuRoziOS0BMPOCYP2uY2GDtTEx7irIG
	 tRyhc1KNJE1eqRhkAtTQzvFly4iC1H3TmTpnYuw1oNjnc2DetTMYvb8GIZwrPkRo+F/2x
	 88BUfd0sYh4K2JlayGllZGW/WpgzXc+SFTkYXabGBNoLWH15KFrVEY2QFYDxV/HwQN7yY
	 2epAYnWDljPr/nWOBAnWv1htEkWMsrcEi5XMdoEBT2FMM3eCxfXvSxCbwcK+F247NQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LajZg/rribHckEPVE87+g+fRo34s+zigQJry9d+86Y=;
	b=tTyGfwtX+OjU7BI5rI2bwXxxvrsA0sD+86Ug6nUQjpFBeLx7M0X9GyavaHIG9SGrylHz
	 zUPALOWHOtNt/SvsHN68bcg0a52pAXfm9pTcOHI9BHJpyXyRDDRGbL/3wROfzhYUr4QHn
	 qxnuX8b4rEondfIucmlx5n4L6iltR+JfswRzU0cMz42tBIHQcFI8VD6esH9hidwxjtNbI
	 hB/JjG+s4PktAmYLtJeHYVHciLrMkh7nIvbvBwZG+m9QG87OgdK6tdTtRsrPUwMZccSum
	 ILNpWDffSd9jiyHDcUSuBUgOCg9e2ALVeQC+TQlxd6TgYiOU1T5vY3PaMKXVFLbUMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1T6a+qQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F2E606A320;
	Wed, 16 Dec 2026 15:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1T6a+qQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F911F00936;
	Wed, 16 Dec 2026 15:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433474;
	bh=7LajZg/rribHckEPVE87+g+fRo34s+zigQJry9d+86Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1T6a+qQLMfNqaKSwXUu1hB/CvWFe2IsG42CqJaoaNVFnK82wz8wfIwYHuJ7I+HgWB
	 RhWxLWyEA/e4pxRekYWCgcYpXmNMwY8HfAOzY1bW6RX81jiQuKV7ymrB2XuwPgT4un
	 hWKtkIBG/LcVSlBOcifzMElUgTarLxN/vsgPkO4k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0217/1124] bpf, sockmap: Clear the end mark of elements added by push and pop
Date: Wed, 16 Dec 2026 15:39:18 +0100
Message-ID: <20261216145347.951375500@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 0048086bd3616b2b3b1b0f122f6268360769a756 ]

The elements of an sk_msg are in a ring of scatterlist slots. A free slot
can have the end mark, because sk_msg_init() marks the last slot of the
ring. Also, sg_init_table() in tcp_bpf_push() marks each emptied slot. Thus
sk_msg_alloc() and sk_msg_page_add() clear the mark of a new element.

bpf_msg_push_data() and bpf_msg_pop_data() fill a free slot with
sg_set_page(), which keeps the mark. Then the sk_msg can have an end mark
before its last element. bpf_tcp_ingress() copies the mark. Since the
commit below, __sk_msg_recvmsg() stops at the mark and frees the sk_msg.
The data after the mark is lost, and its pages and memory charge leak.

Clear the mark after the two sg_set_page() calls that can fill a free slot.
A free slot keeps its mark, as today. tcp_bpf_push() does not read the
mark, thus SK_PASS and egress redirect do not change.

Fixes: 9974d37ea75f ("skmsg: Fix invalid last sg check in sk_msg_recvmsg()")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-16-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index b116e41f87848..f9e488951fb56 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3002,6 +3002,8 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	msg->sg.size += len;
 	sk_msg_clear_elem_copy(msg, new);
 	sg_set_page(&msg->sg.data[new], page, len + copy, 0);
+	/* A free slot can have the end mark */
+	sg_unmark_end(&msg->sg.data[new]);
 	if (rsge.length) {
 		get_page(sg_page(&rsge));
 		sk_msg_iter_var_next(new);
@@ -3135,6 +3137,7 @@ BPF_CALL_4(bpf_msg_pop_data, struct sk_msg *, msg, u32, start,
 				sg_set_page(nsge,
 					    sg_page(sge),
 					    b, sge->offset + pop + a);
+				sg_unmark_end(nsge);
 				sk_msg_set_elem_copy(msg, i, sge_copy);
 			} else {
 				struct page *page, *orig;
-- 
2.53.0



