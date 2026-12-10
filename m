Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915392;
	b=ln8wM4raEocHeN9FYlWHjbY2vap0n1NgNzW9uyEPNXMX1Xs+MBT0c4hzeg1mLwPFGmbq
	 pwjbGH2fZZ7GqP5oQSnjNMhxwEt0ti/WXmA/8cpOo6Z/xCwohtV6A8i7RaBvrYM+2UMcO
	 s/wFixWtIexRiitOpprGFvaheiSvi/tRvzPv5428H60ZPe+sNohrd5BlnQH+kuiVE0+1N
	 62JIXcs8XO4YD2SIljmZFGMuB8BdYrAGx4M5FiEq5rObhsPEPBD7TvoCMZI2t/24OQMvO
	 u3RTAvsvwMbzzbynTtQNN4ATUyNgztFlHImphMChHumIyKz1ZrczHDeBP0yqs8jBuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=enMKNPRxEKQtayW/QHY3DanUJ/+NCANO/NeaMfbVyow=;
	b=izB6BjVfzVQc7PU+1Vw7swKHETEeJsxy8ycvqqX+NBfFxpThv4n1uY6XYGhJC/WRuLdG
	 4/nIIreIkMDaW4tRPyqciph36c787zXdPtsfVjM/6Jr/sqZXt10ugpSjQwWt2gewFRWv4
	 T0KAzdbFy2B6HX+EzUf0KUYSj8eRypatojYsX1ryxtqIY9jSU24gH3qSjn8kQK35QtEkL
	 RNYjY6/3LKPJnAW8xOcsBynYlt/XR1op6eIFmOUWC7sVV+xkYgB/+1MQJxcm0Gbx2KTaQ
	 jd1rW/Pm9IZjG3D0qStN3dD6MU7T10Ln//HukJRyxFwnLhUsSLzWFm1OSfcBMxbVaEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qOHpgX+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89994606A31D;
	Thu, 10 Dec 2026 15:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qOHpgX+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95FA1F0092B;
	Thu, 10 Dec 2026 15:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915392;
	bh=enMKNPRxEKQtayW/QHY3DanUJ/+NCANO/NeaMfbVyow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qOHpgX+a9oFuAfHUJDZmSyyQPWi1bTlHZi/WjAyd2+I2VLVzlaqdtxOEJTFBCXAyV
	 p3VnZrjEQeEv+j6Cdd4DhxhIlyXlB69NMn9KKomw5MDTu/31B6dU6l5RyRX8YHPITf
	 6f+K9bcb5xuS5pPiF3WqQ1SMl6o1V/GfFfCBy3fE=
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
Subject: [PATCH 6.6 007/502] nvmet: lock config semaphore when accessing DH-HMAC-CHAP key
Date: Thu, 10 Dec 2026 14:32:35 +0100
Message-ID: <20261210134023.307936947@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 1ca96f5a387e8..314877fe2f4da 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1950,11 +1950,17 @@ static struct config_group nvmet_ports_group;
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
@@ -1978,10 +1984,16 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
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



