Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913727;
	b=sLsvZAwd+O0vtgPLcIF/aCD3kuFguHnOmh2ZGVGzkxudpkTh0AGdd3Jdgm4ykpgEBr88
	 1ZXKzzLe3rVb+zBfToIb7O2LYNQv7NtLL8xzw2C6QU5ApRr9SDIEeG1cIbgOIo2nMIOq+
	 maHKBEsdr8CbH5noWXN97hH+vWewC2c/W3UMdPfb8zgF/bCdaVBc2baVLfuwBkNYrJRYN
	 tv11fFKgOzWG2fZO8q8U1GNheb8LWOEhxpNQmA8es75HFtufPdHvsTye/D8dn5ekRnIZ5
	 tpzFKlRUUxpTgPnP15W0ggdoypfGUKPJQ3tdDol8wVZe0uODLMJ1GZu4UwLmUEZd9jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Pz4M5CLtB29MVuUWmdl4wonMGYapvVxAHyL8gsQc7I=;
	b=AdBN9VFcHrr93q6sPcyiyxQcyPeDt/eCH9v9g/NJUfpgJsF7ZZD/Gp/ycXJ2HD9o10+O
	 ekUuBmk9f7mEy3fMazG9kZX4iFTCmbQtjWZtw8N4TPjXxDpm+f63FkMpEbZREzrBEYwAp
	 vBLVEq+d6vCe+tEL2QTuxpZDl+tweInsQI1epVQAQr5EaYAe4ylmnF5h7SGdiknVz0ChJ
	 zDoxyVpgjpQ2lh3H+n/1875NdEiPQs/7PZ8oJOxC3IkQOA3iA4BREZxhvu5AdVT0PA9Wm
	 7yYJCWsO96f+qWBgHM80LF7tgGUI5VMQS9ghuOjbW6d3YSmwMzLXtTeSbr9Vduw+e9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nvjwZ0q1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28796606A31A;
	Thu, 10 Dec 2026 14:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nvjwZ0q1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF611F00A07;
	Thu, 10 Dec 2026 14:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913727;
	bh=8Pz4M5CLtB29MVuUWmdl4wonMGYapvVxAHyL8gsQc7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nvjwZ0q1xUAsJ7l7tbFNSWZr+oZOcQ3pDQZ13fujgvB3sv35k958MRabQ572UOZr1
	 AgDSzk0lFoJeIWUKEs8pQy+DnXOol9nkso6LVRx1H6OyAA9OP38TePKbiAuZhjwva1
	 LKUxa3JA0O3SFCPX/3zqZJH0zjs+MZQAN56M2BMI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 007/592] nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
Date: Thu, 10 Dec 2026 14:31:18 +0100
Message-ID: <20261210134032.475638940@linuxfoundation.org>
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

This is a backport to 6.12.y.  The offset reset for a cleared key is
added in the empty-secret branch as upstream does.  This tree acquires
nvmet_config_sem around the assignment after kstrdup() rather than in
that branch, so the locking layout is unchanged; nvmet_setup_auth()
keeps this tree's direct ctrl->host_key and ctrl->ctrl_key assignment.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/auth.c  | 14 +++++++++++---
 drivers/nvme/target/nvmet.h |  2 ++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index de4fd9eeeafb0..d73263e9252e5 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -24,20 +24,24 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 {
 	unsigned char key_hash;
 	char *dhchap_secret;
+	int offset = 0;
 
 	if (!strlen(secret)) {
 		if (set_ctrl) {
 			kfree(host->dhchap_ctrl_secret);
 			host->dhchap_ctrl_secret = NULL;
 			host->dhchap_ctrl_key_hash = 0;
+			host->dhchap_ctrl_key_offset = 0;
 		} else {
 			kfree(host->dhchap_secret);
 			host->dhchap_secret = NULL;
 			host->dhchap_key_hash = 0;
+			host->dhchap_key_offset = 0;
 		}
 		return 0;
 	}
-	if (sscanf(secret, "DHHC-1:%hhd:%*s", &key_hash) != 1)
+	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
+	    !offset)
 		return -EINVAL;
 	if (key_hash > 3) {
 		pr_warn("Invalid DH-HMAC-CHAP hash id %d\n",
@@ -61,10 +65,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
 	up_write(&nvmet_config_sem);
 	return 0;
@@ -186,7 +192,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 
 	/* Skip the 'DHHC-1:XX:' prefix */
 	nvme_auth_free_key(ctrl->host_key);
-	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret + 10,
+	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret +
+					       host->dhchap_key_offset,
 					       host->dhchap_key_hash);
 	if (IS_ERR(ctrl->host_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
@@ -204,7 +211,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 		goto out_unlock;
 	}
 
-	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret + 10,
+	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret +
+					       host->dhchap_ctrl_key_offset,
 					       host->dhchap_ctrl_key_hash);
 	if (IS_ERR(ctrl->ctrl_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index f1691750705e2..25e923f58908a 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -318,6 +318,8 @@ struct nvmet_host {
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



