Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379459;
	b=3LtSVemuXM7QXR+iWBlxzj2RBHNkgBmhr0O5adj9qnf+PIEcJ7nRHiyau+Jlf0/L7MEW
	 LvJeZ8d5qG6c7bWbsSEycSbUwLVO7Wws0HDqGRigrKZhS7x3pCvwKX8cBK0UOqSJR7CD4
	 j5jf5m9G3blUGcdlD5z6Le+6Jre35j1LX+rm93V+PErpvw+Bdws0+wkeCW/0wF9KEqYFx
	 9Mu47fLEbrBPJy7vWovbbotDdc628Cg87Wj/Pvj2VyQM4/QwyasmwUILFPR+al8sZciTO
	 hQiU/G1J3X61PJwGOm1BCWrWcg7RkMCipFWymSv+nD4HCu8+0IoOBDyr2sAH5WG1Fwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gPPQebiqiE0D2sSgaupMJKX1F+IzYNXgOOhPKFRPpos=;
	b=jrB/vsBOpB32fJriMVPUcjyHeqolLPFilR2Q/wa2PievBMGqlYvjbQcXq4HdKx6ZCI6t
	 TQfmnw8LjCJVgWfEPVPZWjOMhY0EPiUAK11EZVS7c6Fkw1QB2xq47cfE5QCUc/5Y2rUcl
	 aDhz8mgF9arFg4z7l3xXFwipwvFyurVkhFeWAlajO7rzqtcrlVZexDopA9ppm/HfyBp7L
	 /2JZqHw3gOUQHssBNGGBtTYhpcLnNmVs+u+Jpirf4A7E1vwISgzh/3BHKkBfRdfDAL8aI
	 ju1APuRaWd+RyHMRK0U0rVC2VMlgjI5emmlthEVCSHEVKKbZBhvrE5t2wI4RoU/9RpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qq31wuDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A940A606A32C;
	Fri,  4 Dec 2026 10:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qq31wuDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2704E1F000C2;
	Fri,  4 Dec 2026 10:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379459;
	bh=gPPQebiqiE0D2sSgaupMJKX1F+IzYNXgOOhPKFRPpos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qq31wuDX2WJeKwJb62gIutgBEMkiEmeaec7TWQO1VVuVRgZdSwKSigaPl3G80pvnJ
	 RYBzbgBlyM5NT1e9S8a4GCv3Lq98BvyCvugayh1jzyoPqMm+WOoIg5Emjs/5WQ23ON
	 AhFCPsAOa+LdnvU8o1W5/JaMBs4qrWbhVN0pwIIU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 037/555] mtd: core: avoid double-free of OTP NVMEM device
Date: Fri,  4 Dec 2026 19:01:20 +0900
Message-ID: <20261204100607.069610648@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 26300879cd8e4612dce66bb8f6ff7cd35fcf3e59 ]

If factory OTP setup fails after the user OTP NVMEM device has been
registered, mtd_otp_nvmem_add() unregisters the user device but leaves
mtd->otp_user_nvmem set. On an error, the caller unregisters it again.
For -EOPNOTSUPP, registration continues and normal teardown unregisters
it again.

Clear mtd->otp_user_nvmem after unregistering it.

Fixes: e0489f6e221f ("mtd: core: fix error path for nvmem provider")
Fixes: fe0b8213c012 ("mtd: core: Don't fail mtd_otp_nvmem_add() if OTP is unsupported")
Assisted-by: Codex:gpt-5.6-sol
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mtd/mtdcore.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 6bda8b9684920..07f7da2b61034 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1029,6 +1029,7 @@ static int mtd_otp_nvmem_add(struct mtd_info *mtd)
 
 err:
 	nvmem_unregister(mtd->otp_user_nvmem);
+	mtd->otp_user_nvmem = NULL;
 	/* Don't report error if OTP is not supported. */
 	if (err == -EOPNOTSUPP)
 		return 0;
-- 
2.53.0



