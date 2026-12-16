Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436137;
	b=Lk41UJNcAu7QqpXT8OIBlh8uImbOVEUZAZa27y16I+fuOSiu0/wr+FnODgDfAoliPJCc
	 eMCFP/293y+fY7uYyATR8l/XAYGnkVKZpQRQ69eWu7E3DccxRDDhleDItrq5Ws9t/R8RX
	 0erLUKerS/G8cPVEW1YSWPf1jyImwHCVgUwIxUoRs9J1/plDgGatBiNzJOCtF7H48ctLa
	 4th+HP5uSJTXxKUo3LbtlNkK1Aom+NKdSrZw9dLKWlbcUjNMi/0rNr7L1E/LxKSiHCGuv
	 DWizpBB2EceVtHbxuejjOvcT42RF63EECqqLU6LF0vphGK0MTTiZ/ScfRS8/n/rbhPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGtN+qpNO8NxqEBaJBsgj4XZpBVhA8wmYvXhIM4IHLI=;
	b=oJBzp3FQBA6n2ozyL5O9GphPIiWF5mNFntrkBsFbtvqiptDEFL8BgUqUqA/mO1EDmDNw
	 gbtzct3uxqXNs9IA83yuLdQ+oYsV6aZly67MpHdOFxHciy+gZzdnDP5WLn/ZbkN3dcLTc
	 FcA6gX5vmWPXA1tfG/mWl0a1mJJO8OPLT5KOAki4qne4Fhyf9jAz/I7Xq3vs6FopvQeIe
	 AYDQYuQYikN0tp7jubt8q3ayuh0VLOxYWca4DLp7K3ii0syYIGPp+PDYAWyYliltKjZT+
	 0y0K/1u1KVmoN5YG+mxOgqf4VnZNIUWASc00yzXweor9gc0Ucd0HPrZDx3p2qO1O4nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cCeJILFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8064E606A68E;
	Wed, 16 Dec 2026 15:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cCeJILFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F101F01806;
	Wed, 16 Dec 2026 15:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436137;
	bh=DGtN+qpNO8NxqEBaJBsgj4XZpBVhA8wmYvXhIM4IHLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cCeJILFVwN6XmWSwVK25Zp4nYqcm6rWY+W62hRPODO1Pj1phgoZufgN61x1X7mliW
	 Qa4ea4j3PMMszyu77vQ6JEAIXKuhT6C9x/1rtMY6k+iyS+LKQDz7SGvnN3IRcy026Y
	 Hv+ZIGl2k8qnh6k8iU/vT4j2MdF9n08IHMCKYar4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhengping Zhang <zhengping.zhang@airoha.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0941/1124] nvmem: airoha-smc-efuses: Fix the SMC function ID for eFuse read
Date: Wed, 16 Dec 2026 15:51:22 +0100
Message-ID: <20261216145406.380419053@linuxfoundation.org>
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

From: Zhengping Zhang <zhengping.zhang@airoha.com>

commit ba4b6b9b589e60f7e5d39f03b7bd2636781fbf45 upstream.

The Airoha firmware uses SMC function ID 0x82000005 for the eFuse
word-read service. The driver currently uses 0x82000001, which does
not select this service and prevents eFuse read from working
correctly.

Use the correct function ID and rename the constant to
AIROHA_SMC_EFUSE_READ_WORD_FID to make the selected operation explicit.

Fixes: b7846af2e6ca ("nvmem: airoha: Add support for SMC eFUSE")
Signed-off-by: Zhengping Zhang <zhengping.zhang@airoha.com>
Cc: stable@vger.kernel.org
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-8-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvmem/airoha-smc-efuses.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/airoha-smc-efuses.c b/drivers/nvmem/airoha-smc-efuses.c
index f43c8c4c30ce..7ee8123490d0 100644
--- a/drivers/nvmem/airoha-smc-efuses.c
+++ b/drivers/nvmem/airoha-smc-efuses.c
@@ -11,7 +11,7 @@
 #include <linux/of.h>
 #include <linux/regmap.h>
 
-#define AIROHA_SMC_EFUSE_FID		0x82000001
+#define AIROHA_SMC_EFUSE_READ_WORD_FID	0x82000005
 #define AIROHA_SMC_EFUSE_SUB_ID_READ	0x44414552
 
 #define AIROHA_EFUSE_CELLS		64
@@ -35,7 +35,7 @@ static int airoha_efuse_reg_read(void *context, unsigned int offset,
 	struct airoha_efuse_bank_priv *priv = context;
 	struct arm_smccc_res res;
 
-	arm_smccc_1_1_invoke(AIROHA_SMC_EFUSE_FID,
+	arm_smccc_1_1_invoke(AIROHA_SMC_EFUSE_READ_WORD_FID,
 			     AIROHA_SMC_EFUSE_SUB_ID_READ,
 			     priv->bank_index, offset, 0, 0, 0, 0, &res);
 
-- 
2.56.1



