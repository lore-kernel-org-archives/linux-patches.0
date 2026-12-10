Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916857;
	b=JcEADSx4ZQoBPxxU+I72fmF04dNYZprH/hyacHW5xKoEse1Xol8fesnHfqLD5MUsAHB7
	 UCzH6+3nM+iFw7Y3B6HTRNc2oWUPswb7DR1LsmT7YmyjwETZRRbvTAEMuUsHJ5Q03o+DC
	 nND+6f+17T4I+Hyx1h/FZG1U6tqZgeLyobdac3S7x3/qBXm/npm/SgQ4Sp+2ig6sNkSzi
	 GHGnZBLWkacCxbBxV2T8YsQOv6RSGKmmgh4ffgocGOPVRYOMffTt5qkmdmiqTFIjlwb2D
	 pQZ+IROFNV/m7oipb8NXBHye3PR7tIaMpoYSx5o3rdvUcB0YY587w6fKZUJe00hfvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ZPaD0k6s7bRTqjmxmxjYMKWZ4UXanlhmuridcP9fHM=;
	b=VRrntmDL+oF16udQ0y4XA5mk+kei8H9XoiiFblyIADvVCNoWdeS0Ym1VWre/XydHp5OD
	 2bgAf3i66zdMMqbvUYyIFXjIgLijEe4nTYMlXFkPqSlF9wpa0Jh0dCjsHKv/EqR/KnFF0
	 zgleYBV6uEHMY+W/I/b8osoDZyoHPwIFlq7Zrl8zcjZr+Z2YrABJXTrpCEDg/PM//iiRj
	 DtlqhoPMzFUzeDQj6ua0qn8K2XHl57zpD265zHCHry2MgfVsEc1F/v/Xk7mCiSd+Nxz24
	 hqrqY1d4m8I75DKwxCm4xVwjzhWyWztWRHV6SUCZGflRHUmcwAE+SZXm1Pb9Ph3Tg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xoahebUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD13360A260A;
	Thu, 10 Dec 2026 15:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xoahebUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170CB1F00A18;
	Thu, 10 Dec 2026 15:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916857;
	bh=4ZPaD0k6s7bRTqjmxmxjYMKWZ4UXanlhmuridcP9fHM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xoahebUKV/aagQkXe7t1gTTMz6eZe/CzIenIbPjxMzsg2Kznks6ymN/k9x0Rbxpu0
	 v5RG8CU2Y0L56jXMHqZO9yh2wsCTbXrljgDB2XsaeSiPu7BLTPIAWOnDZa0Ew6MpGk
	 mAc+8NcwvzcHy4gBZZVY1769VagRMuxNH0yZVCZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 003/443] nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
Date: Thu, 10 Dec 2026 14:33:26 +0100
Message-ID: <20261210134019.939115763@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 62dae895f986f7459fea1deebd89a0bce76a886f upstream.

nvmet_auth_set_key() accepts variable-width hash identifiers, but
nvmet_setup_auth() always skips ten bytes before extracting the key.
For "DHHC-1:1:" this starts one byte past the allocated string's NUL
terminator, causing an out-of-bounds read in nvme_auth_extract_key().
Other nonstandard prefix widths also select the wrong key bytes.

Use %n to validate the complete prefix and record its actual length
for both host and controller secrets.  Keep the offsets as int, matching
the scan result, so whitespace or leading zeroes in the hash identifier
do not truncate the saved offset.

This is a backport to 6.1.y.  nvmet_auth_set_key() in this tree has no
empty-secret branch, so the offset reset that the upstream commit adds
for a cleared key does not apply here.  The %n parsing, the offset
storage and the nvmet_setup_auth() lookup are otherwise unchanged.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/auth.c  | 12 +++++++++---
 drivers/nvme/target/nvmet.h |  2 ++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 6ed832c4ec964..43e9555f66c5e 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -24,8 +24,10 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 {
 	unsigned char key_hash;
 	char *dhchap_secret;
+	int offset = 0;
 
-	if (sscanf(secret, "DHHC-1:%hhd:%*s", &key_hash) != 1)
+	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
+	    !offset)
 		return -EINVAL;
 	if (key_hash > 3) {
 		pr_warn("Invalid DH-HMAC-CHAP hash id %d\n",
@@ -48,10 +50,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		kfree(host->dhchap_ctrl_secret);
 		host->dhchap_ctrl_secret = strim(dhchap_secret);
 		host->dhchap_ctrl_key_hash = key_hash;
+		host->dhchap_ctrl_key_offset = offset;
 	} else {
 		kfree(host->dhchap_secret);
 		host->dhchap_secret = strim(dhchap_secret);
 		host->dhchap_key_hash = key_hash;
+		host->dhchap_key_offset = offset;
 	}
 	return 0;
 }
@@ -172,7 +176,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 
 	/* Skip the 'DHHC-1:XX:' prefix */
 	nvme_auth_free_key(ctrl->host_key);
-	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret + 10,
+	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret +
+					       host->dhchap_key_offset,
 					       host->dhchap_key_hash);
 	if (IS_ERR(ctrl->host_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
@@ -190,7 +195,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 		goto out_unlock;
 	}
 
-	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret + 10,
+	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret +
+					       host->dhchap_ctrl_key_offset,
 					       host->dhchap_ctrl_key_hash);
 	if (IS_ERR(ctrl->ctrl_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index be8affa1aab18..e04f913a2e3ef 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -298,6 +298,8 @@ struct nvmet_host {
 	struct config_group	group;
 	u8			*dhchap_secret;
 	u8			*dhchap_ctrl_secret;
+	int			dhchap_key_offset;
+	int			dhchap_ctrl_key_offset;
 	u8			dhchap_key_hash;
 	u8			dhchap_ctrl_key_hash;
 	u8			dhchap_hash_id;
-- 
2.53.0



