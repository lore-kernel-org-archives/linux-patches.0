Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914979;
	b=WDvjL6JDkHRVb2N/qB5YONAoZmCx4B11rfaeSZE9DuDn2hYT6VwvzZ3UqyGvUDc/UdOy
	 sqk1ZTYde9BuUOuJZnh2degIL2EE6RISBqnmPLdUM0UBmrrWURvSoGb98S68oUdBIPflZ
	 UUQr2kmO035q//FXS9Cy5qyGt9pnS1N9AB3bLzR4qpoKasy632H0xGHnyOUM+FRnn8HWZ
	 C2Wo1am8XRMgDcCb5Eo8f24iLtOkmoIyI/KkwY2i5I0a+BoZdbOp+NMft9OS00pzEZeh9
	 OJi9gNmcozQKzN3MMB0c+9UagfFVEODv2U+5/Zv8wcy/e6qpoCY2ItqH/aKcqvo/yig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QxafxLTAHAtXhHuVWN+judQnIXGF2PmYapXLuWLLajY=;
	b=ZStG9hWFeLcULiemgeY6bfzcbHzj1CkYYD6Bqog2Sgp6qULxSyw0WFgVYqsKyOzrs4CB
	 bP60i8tsrJS23s/VdEOe+0GVbMJXoioerb0lMUOY8yAbBEOgoy498vwQHptbPioJ3oJSp
	 T5GmIf9bKKP1Xlqm47GAVcVF0HjV7MVRHs4uCraNPEaxRS58fAodui+q9GNL8v5mSf3GH
	 N0bCqyAWWpi/5e7i4UYi5+sTV+vLTubTK2ETgmGGC36e+JQ2tlGSotZ8y4TqBJVeZAJTr
	 Oi9PRPvA4pGDmG3xrIur1VaYve7l9XeIUTxKEGdlZPNdcbg9+eHQ2EIwgfO+3fpG7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMEI7WPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FE4606A31A;
	Thu, 10 Dec 2026 15:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMEI7WPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520D41F0092B;
	Thu, 10 Dec 2026 15:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914978;
	bh=QxafxLTAHAtXhHuVWN+judQnIXGF2PmYapXLuWLLajY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMEI7WPwg/nAQ4x+ZMHvtOTyf3ftj8AsrT7qxEHZB7sShkUlYoCnMvoSQ2ZsZA3UX
	 ZV4MJtsNhs6A11DeowyIjgAcxnwU+/mAGVUIXzpQi8NmFxEA75UO5/tcBt8IDWUuNP
	 LoGqPTHk4A8OLdfSFqAiBEIfw4CFEPTxqOZlQrF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 459/592] bpf: Require CAP_PERFMON to read pinned maps with special fields
Date: Thu, 10 Dec 2026 14:38:50 +0100
Message-ID: <20261210134043.906103223@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 398557b30b9cd673a762d284c714b5c6b2769fbe ]

A read of a pinned map prints values as they are in memory. bpf_timer,
bpf_wq, bpf_list_head and bpf_rb_root are arrays of u64 for BTF and have
addresses. Refuse open() of the file. BPF_OBJ_GET works as before.

Fixes: b00628b1c7d5 ("bpf: Introduce bpf timers.")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-32-alexei.starovoitov@gmail.com
[ sashal: Used ~BPF_SPIN_LOCK as the field mask in bpffs_map_open() because BPF_RES_SPIN_LOCK is undefined. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/inode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 2d625071f1ee3..f0b045ebb2dc9 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -276,6 +276,11 @@ static int bpffs_map_open(struct inode *inode, struct file *file)
 	struct seq_file *m;
 	int err;
 
+	/* Special fields are printed as they are. Most have addresses. */
+	if (btf_record_has_field(map->record, ~BPF_SPIN_LOCK) &&
+	    !perfmon_capable())
+		return -EPERM;
+
 	iter = map_iter_alloc(map);
 	if (!iter)
 		return -ENOMEM;
-- 
2.53.0



