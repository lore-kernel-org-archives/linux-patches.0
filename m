Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916838;
	b=HI6Oh85SLC0vI8dNt5xjLuUFcjptosP8IPLaUL7ZKImcwI1d+Z1DadEmu1InQ0El2/cp
	 GHxmcXgCiLdcGHApNjpfu0F5vF4TOeFAqfp22/tNwZmJbb1abuwxXEwT7BVfdVtzMpyxW
	 RPymPE63vgTWzM9Rr7CjXfu1Frxl9HCwU+c/C5soGsmmsJhD5FLanMif4F2dsZDMbneQO
	 X3ur1J/OcckG0l4YJqEossbYXt1QdtNe4b8t4Zp9mv8cs1Hn6y692mitKprMc+ai1mswx
	 BIh4ZsgFgzmEfF7PN/MRW6h0iruUwqNUwq3Pe+sxTOtglMtwprKn66bggtdEdaJOgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FT2l5oBlsuSco2zZ4yYhxxrWYl4g1oHqfqz+8/jHU0E=;
	b=BRRw0QuQn+ff0olwdYSCQAXcSWpRduK7OKH5iut5NafYBKIQvqGf7bF+JzZ28vPvQrXP
	 9/M+SsFtI7up6Og8LrEZ94+SlOrazQdxVQqn6iG8kXTLxmWdHnBXe3WKrnpOzPR5dSLjh
	 h1VCm+RUcAlYZx2cVYFkML0nV2htZCf63P69Dk4hcfKO4XZGL4q6f6MWcN0GZJDHG/CAE
	 tWL5+5oB6g6bN2+GK9oJ0I0xfx1UPkqHJuEI1JNrVV2R6C3UG28dEnnf7ZSUDAXv/x0kq
	 VE20wpI7PjHNyj3xFXLzXSrJ+WkIDWNjg+ckDgfv3KpQo7EXrreQOgSdW4jWY+yZuOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lemvjHTg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50F8606A690;
	Thu, 10 Dec 2026 15:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lemvjHTg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A12B1F00A15;
	Thu, 10 Dec 2026 15:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916837;
	bh=FT2l5oBlsuSco2zZ4yYhxxrWYl4g1oHqfqz+8/jHU0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lemvjHTg5e8UBpr875wks0wQlYNVl2t9nrLJmivdtxMCCPFvXQDwKv+hdmZu1zG3I
	 FNdymgRTrH9bMzyCtPV2IrBJpbhrg1wTGRvn+SBTS5SJa/XO/uPU5wbFVhZS7h1U4Q
	 8SX1Db+Auqoy50D+DP9cn/SWfGM986bc5yxIfT18=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@suse.de>,
	Daniel Wagner <dwagner@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 006/443] nvmet: lock config semaphore when accessing DH-HMAC-CHAP key
Date: Thu, 10 Dec 2026 14:33:29 +0100
Message-ID: <20261210134020.015464409@linuxfoundation.org>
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

From: Hannes Reinecke <hare@kernel.org>

[ Upstream commit 213cbada7b07bf66409604e0d0dcd66a6a14891a ]

When the DH-HMAC-CHAP key is accessed via configfs we need to take the
config semaphore as a reconnect might be running at the same time.

Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Hannes Reinecke <hare@suse.de>
Signed-off-by: Daniel Wagner <dwagner@suse.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/auth.c     |  2 ++
 drivers/nvme/target/configfs.c | 22 +++++++++++++++++-----
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 43e9555f66c5e..87dbbdee7f054 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -46,6 +46,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 	dhchap_secret = kstrdup(secret, GFP_KERNEL);
 	if (!dhchap_secret)
 		return -ENOMEM;
+	down_write(&nvmet_config_sem);
 	if (set_ctrl) {
 		kfree(host->dhchap_ctrl_secret);
 		host->dhchap_ctrl_secret = strim(dhchap_secret);
@@ -57,6 +58,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		host->dhchap_key_hash = key_hash;
 		host->dhchap_key_offset = offset;
 	}
+	up_write(&nvmet_config_sem);
 	return 0;
 }
 
diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index f133c5ca3f456..ebbdde4de8918 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1837,11 +1837,17 @@ static struct config_group nvmet_ports_group;
 static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 		char *page)
 {
-	u8 *dhchap_secret = to_host(item)->dhchap_secret;
+	u8 *dhchap_secret;
+	ssize_t ret;
 
+	down_read(&nvmet_config_sem);
+	dhchap_secret = to_host(item)->dhchap_secret;
 	if (!dhchap_secret)
-		return sprintf(page, "\n");
-	return sprintf(page, "%s\n", dhchap_secret);
+		ret = sprintf(page, "\n");
+	else
+		ret = sprintf(page, "%s\n", dhchap_secret);
+	up_read(&nvmet_config_sem);
+	return ret;
 }
 
 static ssize_t nvmet_host_dhchap_key_store(struct config_item *item,
@@ -1865,10 +1871,16 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 		char *page)
 {
 	u8 *dhchap_secret = to_host(item)->dhchap_ctrl_secret;
+	ssize_t ret;
 
+	down_read(&nvmet_config_sem);
+	dhchap_secret = to_host(item)->dhchap_ctrl_secret;
 	if (!dhchap_secret)
-		return sprintf(page, "\n");
-	return sprintf(page, "%s\n", dhchap_secret);
+		ret = sprintf(page, "\n");
+	else
+		ret = sprintf(page, "%s\n", dhchap_secret);
+	up_read(&nvmet_config_sem);
+	return ret;
 }
 
 static ssize_t nvmet_host_dhchap_ctrl_key_store(struct config_item *item,
-- 
2.53.0



