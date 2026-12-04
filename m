Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386059;
	b=O+EgmbB/r1DOn3iAeisg8D+dH8ZmPGIBnHIm7pcGC/Pv7pP3IGy2AluC4PMybCW5HUKe
	 O1BQpgBHUhSIS31yo/EnJstGZHC1eGJxkizu9E+5Sq2jD8tc6Cf/qT8d6yL8L1D4ah72L
	 3r7TLG3KUs/Nrr6sIou3ExNzgJtnuX0nuHfWSFBAIDeQ7UAM6r/xlbKVX0M2ac0nnY0xf
	 x74FfpQY6Kj0k/rgu/F2p94U0tn6E1oenekD7vdh9E8X4oPwMKTLldJ+ZTIBJ0t0ysP+M
	 BOXoRt6Nf+85FZxRORsmsDz17IdnbufV+1F568JIRJdrQ2m55HK090KTIKU68Oxj52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+L/k+vx93z2a8ys3CENCVSxvlpJ04KXt0MY5WUyRzY=;
	b=sEu8l38yG6qjefb+eIKT1RwmDcAL3/Q9fLkm86AuFGCre+WTq9oFkW893IWRhrPsAO+N
	 GvWXMKEPZVq8Nj++n30I+NN9b1qxEvaNsVuMFhOEPtBZMcBRsfqHOE2E8x2wZds1ScaCU
	 1BaZwsz/Gy2KbVu6oVXMOpJFm9zcMLYiySHtdHe/tn7Q2PBnu9DYa4Sr3K7pM5nIhP/cO
	 7c8sGQcASVgock7gWIVFW/LOpdRaJzYPa/oIiZgNEBPEK8v4nL9D+kG0rejont9848Z3Z
	 DVhxQfNSI9ioN3WhPCAhDFPr/I/e4uJBEPJTydJ0KCcImSnJHOXxOExrxmDm3sLbWaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqJELzAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B4C606A322;
	Fri,  4 Dec 2026 12:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqJELzAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939F81F000C2;
	Fri,  4 Dec 2026 12:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386059;
	bh=P+L/k+vx93z2a8ys3CENCVSxvlpJ04KXt0MY5WUyRzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zqJELzAzjDKHDuTq9BhCvpYHTEGDQU6QmsWao9PXq6opuGih9v7OQ/dKcpBnO349U
	 /o1TCN1W+VI3vlML7uJCeUp+J4t+Z1ntvGJmkItcadMDYYG0J4uQaXf9luHZq5alpH
	 zH3A/9q5ioc+soyTm+2GOAA80F6QK1N0Wf3cBF/E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0768/1167] mtd: core: avoid double-free of OTP NVMEM device
Date: Fri,  4 Dec 2026 19:03:15 +0900
Message-ID: <20261204100722.094951376@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Dropped the -EOPNOTSUPP context lines, which come from a commit this tree lacks, and added only the single mtd->otp_user_nvmem = NULL; line after nvmem_unregister() in the err: block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mtd/mtdcore.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index d9a0caf1f01b4..965ea4f5e3705 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1028,6 +1028,7 @@ static int mtd_otp_nvmem_add(struct mtd_info *mtd)
 
 err:
 	nvmem_unregister(mtd->otp_user_nvmem);
+	mtd->otp_user_nvmem = NULL;
 	return dev_err_probe(dev, err, "Failed to register OTP NVMEM device\n");
 }
 
-- 
2.53.0



