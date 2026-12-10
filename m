Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910126;
	b=Nw9kDYY9g6ye+LOk5t6aMD9dQYmuiJXbVq+YqaNFKRSE/jWYfuNQZIY1YRPLiamgRboj
	 0Z8WwyEyVTCzBSH20j/I8TZlTAYYVMrlsn7Q1Uq/uYIvaiQOVEUjehnzvWFUymi+8fUmA
	 qO6y6+kOQUsKr4UcYPy/0XdYIPpEaGPYnZPtqFdxcLPs9HQRyjJp88nL0Pmp6L8Vy6ku8
	 FNjMpp4RLHEUNwCsvhFyobsy68asq1W8duEkAQG4jpjivT5XgQ8b0zmAqSyvc19Y4EDaA
	 TjpKvYBJwfrnldvh1NMsWsWKo1sgu25Wfmn5eXOfanigwv/UyzDpjiFUUq/6lQ2GmFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h2UgHa4I48oPAjrTckWQGpsU07koQlWRqmf7407W0ak=;
	b=sMUKfgBdWlGi4IVBF7N+7zANbeGTvlcMra/YRdLWFCzApWuIYyv25Bn50bH8p3PZlANs
	 yMBW2cKNbUNO714d3hRgSLSS5ogPIuX6HYlSpJkLsy1lrd176M8G++0qxNhRLhSYDzpMX
	 ryKxA87JIkbV0n3A/CbMXyW7sRiaaVndMp2gLU4G4BxK4gRLOhMlz/Ape6LJfZNAZL5NV
	 72So264lCOMqgIs5zrL5Jagih5E726E0DqM7Cv9T7bcei6H1I6TW8TOVj2q3i9FkndBqr
	 3EdHeb9DN0wiGPPAOWAHKRXL6lly3PWGZHWwO6mBW1x12dIcI1EDJ9e20gXFGkn4HVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=upybKqX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F420C606A32D;
	Thu, 10 Dec 2026 13:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=upybKqX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E2B1F0092B;
	Thu, 10 Dec 2026 13:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910125;
	bh=h2UgHa4I48oPAjrTckWQGpsU07koQlWRqmf7407W0ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=upybKqX9e14n+GCz0pjlvdvl5r7vAxoya1eDp3M2C23IKjjTzeI8B4pag4QQXuIT1
	 1Iinoyash3bGmCFDVolwds5O0lXNVPQEtsZYMe71I+SJzllDQ9h7VALfIwWDjJrrml
	 qMcByxp6sCj8ppyi2NrWGyYaAhK3KdurILsj2DSI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 002/509] nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
Date: Thu, 10 Dec 2026 14:32:29 +0100
Message-ID: <20261210134023.298867691@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

This is a backport to 7.3.y.  The offset reset for a cleared key is
added in the empty-secret branch as upstream does; this tree acquires
nvmet_config_sem before the assignment, so the locking layout is
unchanged.  nvmet_setup_auth() already has the upstream shape.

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
index ccba84b1344e0..a4cd045515dc1 100644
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
@@ -52,10 +56,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
@@ -177,14 +183,16 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	 * Skip the 'DHHC-1:XX:' prefix. Keep the old keys until the new ones
 	 * are there: a controller without a host key needs no authentication.
 	 */
-	host_key = nvme_auth_extract_key(host->dhchap_secret + 10,
+	host_key = nvme_auth_extract_key(host->dhchap_secret +
+					 host->dhchap_key_offset,
 					 host->dhchap_key_hash);
 	if (IS_ERR(host_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
 		goto out_unlock;
 	}
 	if (host->dhchap_ctrl_secret) {
-		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret + 10,
+		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret +
+						 host->dhchap_ctrl_key_offset,
 						 host->dhchap_ctrl_key_hash);
 		if (IS_ERR(ctrl_key)) {
 			nvme_auth_free_key(host_key);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index aab65ef2f24bf..4427814197f24 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -390,6 +390,8 @@ struct nvmet_host {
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



