Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436034;
	b=wvE05BZzuiUMaQ0wGWbMep7ai5G1D3TSiCpdbk1ODKpL007obO7Hj5gSAYX51KPwUwkm
	 av18CSk2rTM5Hk0SQZPNS4+o5brZZPZi4iuU2exjiN0iU3nVdJsRKhpRN6Nfs9U/4nNif
	 wq3Zjn1JLQ6trCahVzkOgSoFlVZyeQzluR9fG0dd9xoF7QOW31MUWpZXyEeR4g0Drbg7v
	 cWqeVpcDZK8HlgoUgBMHkb5MWcK+LA8RdveVg//OAngPTWdlMp5Mo8Ha0liaQ25N38DK/
	 rhoMz28jeBK21WifwApCjuVHEMhtFeG6GAVolN4jadYCKyBbPUKJAATDEFs8aad2sSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEG8w3mWqBLdIhRdzWR8/3/VX647T1kQX4J5ijknnhc=;
	b=QKKtPrEqBK5XDEGPx5d5Jn/pFQpxA03oei8z/tU8St5wvVGIv3TvSNt6Xp+TSF7OKFHa
	 29IFem2clBHhzpy9RVazLq2hYsdx7hAQMYTkYvugTGNeJs7rQCk3r4cf5ZLqqWjVF77zy
	 ud9r15OXMuDAm4/0F1pzt7/IiV7/dGT4g4icUSOzsUctQ5OxOWwXX/nCUY9fepAgAK5Nt
	 MGOmDLIALAA+9Fr9SBemz6Lm4BwaR5lBahhZ8ni9Rre7htiDRtA24HJF+titVvLWb9sxs
	 04sQLqswxMJvxwa2uGLtNEnESFQJX/7BzFDU5riaNcPb7rfSfJmR4P637+/dg4ZnNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ib6G7QdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D51606A32D;
	Wed, 16 Dec 2026 15:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ib6G7QdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD431F00936;
	Wed, 16 Dec 2026 15:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436034;
	bh=fEG8w3mWqBLdIhRdzWR8/3/VX647T1kQX4J5ijknnhc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ib6G7QdAdZZoE1ur9B6nB/plgs73POORfQykip8Wzps3OGSZbr521hz0OhY20xg6A
	 qhuTRWG5w4rkD93YaUd0zEwXRUoXVR/77Bmjn7GVNuQlhl4yYqcHI4RVpoenZ0gg8I
	 waHMaVoz+88Vxw/5w3Zp6wq027XdOzkg1hxb8h18=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling2709@phytium.com.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0913/1124] mmc: core: Mark the end of a truncated scatterlist
Date: Wed, 16 Dec 2026 15:50:54 +0100
Message-ID: <20261216145405.669100608@linuxfoundation.org>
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

From: Zhu Ling <zhuling2709@phytium.com.cn>

commit c4951075e3e0e94ec928f8bd71587840c8c5f806 upstream.

mmc_blk_data_prep() maps the remaining block request before trimming the
scatterlist to the size of the current transfer, for example during
single-block error recovery.

When the transfer needs fewer SG entries, the trimming updates sg_len and
the length of the final retained entry but leaves SG_END on the original
last entry. A host calling sg_last(data->sg, data->sg_len) on this list
will hit its end-marker assertion.

This assertion was reported during read recovery with a Phytium host
driver in a vendor Linux 6.6 kernel. The same trimming logic is present in
mainline.

Mark the final retained entry as the end of the scatterlist. Subsequent
blk_rq_map_sg() calls can still extend the list: blk_next_sg() clears
premature end markers before advancing to the next entry.

Fixes: 6a79e391df29 ("mmc_block: ensure all sectors that do not have errors are read")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling2709@phytium.com.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/block.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -1506,6 +1506,7 @@ static void mmc_blk_data_prep(struct mmc
 			data_size -= sg->length;
 			if (data_size <= 0) {
 				sg->length += data_size;
+				sg_mark_end(sg);
 				i++;
 				break;
 			}


