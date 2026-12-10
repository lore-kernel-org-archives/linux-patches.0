Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914951;
	b=jBmIwe+TUtoWPujPAl+Yhpi1H4N22nfZqKJ54iW8o65XT1D8p++k40VDMIT0zk2vYQW9
	 UTwXi8rxctzsuL2Txo/PqdUMWCiRo/Y0DBU69OpryxWZR6IFZnBW+vDspMfJCHmr9oJw6
	 6ezp7EGJnKlSaVsm/HSIM75lXyLy4D1FG2lczEvlZ+g4wVzaLE8EfE2vuulv0teK/c7Uk
	 Yg8JGKbKHlt4fuOuKHDRmzv4sogyYlwDzBC91BtG1lGEivHsqFBjNqoCt5IjE28BZuIBH
	 iQQZ84cv8E0HAbVvVOD8bDRANEoqUCBD2/+nm5pSrV9h/TOXDBto2gkM+Z6E8bYNFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGevoOlYHhaDPXFPPZrvnLn2pcPhh1i7Cc6H9n0F+Jk=;
	b=hCVjP/5Svf6RRiSbVV1SsGhK3jk7g181eZg9zuXu8IaAx3bL/VWnB0kQpgxKJl5qLnX8
	 PFZ5z+kOn9ahsB366upKM2FNSEs6FdtWKsbbj/m+ldgxoF/GMqS7WhpstY9NMuYGufBim
	 eBQ1vJGl48iE5Gh0Y0xsHTqf3kYzArN5J9UKnjkGJRx3VOFzGREKEHvXk75c2mBewKy5y
	 us+ojxYwjHNT1cdaNNVr/p5Dps+1BdC/rBPtxtrttaXBr6JwUceoZDXSr7MUFDnv/N859
	 GgHIuX7uShIrxpxA9GNP7eCrYD6wTtvy2y3uM60aqvRZ/XtWQizqzQd4BU5iaW5Y9Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCEcU0Z+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B0E606A334;
	Thu, 10 Dec 2026 15:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCEcU0Z+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30691F0092B;
	Thu, 10 Dec 2026 15:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914951;
	bh=DGevoOlYHhaDPXFPPZrvnLn2pcPhh1i7Cc6H9n0F+Jk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zCEcU0Z+P2Hl2sTzoljwvOIIfRsWR1mlx5LGceEuC6Jok0xWlza+pde0AqSFkMm4u
	 xBAcX/5ZBa+1IQtfEqYbComaRogrZVyoxzv+I6O0IgsUnRshiLcFUObgtHaOUrgCA9
	 RxkzhGCEkjnNjeeEEh/G3piHjx0xUauQCvcZ7XVU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 450/592] bpf: Do not trust the neighbour of tp_btf/neigh_create
Date: Thu, 10 Dec 2026 14:38:41 +0100
Message-ID: <20261210134043.668064120@linuxfoundation.org>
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

[ Upstream commit 2c517088d2ef5f9b17fcb2e44a296e36c5a91843 ]

___neigh_create() calls the tracepoint before it tests the result of
neigh_alloc(). It is NULL when the table is full. The verifier takes it
for a trusted pointer, and a load through it oopses:

  BUG: kernel NULL pointer dereference, address: 000000000000013c
  RIP: 0010:bpf_prog_56e3384dcafb1b5b_on_create+0x61/0xc4

Mark it untrusted, loads through it are probed then. PTR_MAYBE_NULL
would refuse programs like bpftune, which pass &n->parms to
bpf_probe_read_kernel() without a check. The pointer cannot be passed
as memory or as a trusted argument any more.

Fixes: 838a10bd2ebf ("bpf: Augment raw_tp arguments with PTR_MAYBE_NULL")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-12-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/btf.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 414b91fd1c75a..94ad886503643 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -6584,6 +6584,8 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "mm_page_pcpu_drain", 0x1 },
 	/* .. from mm_page event class */
 	{ "mm_page_alloc_zone_locked", 0x1 },
+	/* neigh */
+	{ "neigh_create", 0x4000 },
 	/* netfs */
 	{ "netfs_failure", 0x10 },
 	/* power */
@@ -6812,6 +6814,9 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 			/* Is the current arg IS_ERR? */
 			if (raw_tp_null_args[i].mask & (0x2ULL << (arg * 4)))
 				ptr_err_raw_tp = true;
+			/* It can be NULL, and programs that do not check it have to load */
+			if (raw_tp_null_args[i].mask & (0x4ULL << (arg * 4)))
+				info->reg_type = PTR_TO_BTF_ID | PTR_UNTRUSTED;
 			break;
 		}
 		/* If we don't know NULL-ness specification and the tracepoint
-- 
2.53.0



