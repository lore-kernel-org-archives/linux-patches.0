Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911616;
	b=OO2CvrZpLQGCqVN2qzHbtEmFTJNVg4+KPx94b9bLA2ZD6MdJt4mx1JBTzJa68tUd6MjK
	 vgyq7sEzguOZFl8781oO16FtUeXNdw1Aeet9QKUZjqzYZaYm5p9aNEd2rqo/E2r9CVbt+
	 N+ofSRg4hLzjmPFpSn+GMYU75ThfTiuaK+rcZ/Tn13zWbqV0/DGxSjcmhf77x+dj7ZKi7
	 K83NixK5alxT04ycVfZdMXK+SweoAylWve5DoghhCYNs9a1zVrolQQjGALt5ieudb2QIM
	 4VlONjNkIPVYVu9ESIlUMOekGuvC1vvSqd8n8y3g2kn5UMsa62UmauFUlTUoEeT+5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5KulVusYmeqd45U1Yi1sk5ssP9os0EPsCdaAqxJgkI=;
	b=Sw0E549HKoXINklsm0/3FVcJmFG5Hlo3HuYzjG5m7Zd/1DBTuRtwB5s3N+ij6uhF8V/j
	 0fkS33UPZWcmSUHrbjT9BWZJPyMdaq0tsCqDNmlZKM39I3ea5srbvNE1VbB0C/SSOjzZa
	 K2nRwXRLelOjCvsjBx2WY9kCeInkCvGrZU/GHc3FHoLyHOyztHxc/Q3WClCR9chlJAc7k
	 9WYc5/lrfe4OItxzHS3j6wumDJTVm1g52ZDLXStezFYsbKpVhgSdnsgmwDwwA1TPEd5IC
	 IsWSw/2Qg3D/iOjvO6/kLNTIYdEHzAgfaSiAgig4eE72B7PBB9dztTX0l133+iyVLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XOL922dG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2917E606A31A;
	Thu, 10 Dec 2026 14:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XOL922dG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CFA1F00A04;
	Thu, 10 Dec 2026 14:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911615;
	bh=I5KulVusYmeqd45U1Yi1sk5ssP9os0EPsCdaAqxJgkI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XOL922dGupeUn3OCCV1agpr0VzMTgrufp5SRxG5UCmYgL/02hyYAvywG0k5nMuqbN
	 hvMW82osKfQbTmK8zvkex5O49Pb7o4H9IYIA03R8iyp7tgw28T7OjBHeEilpcMWgjU
	 QxQg4iP9pqrUFNCV8u82xpUReFSJqU+uwIBsyfPs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 003/588] nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
Date: Thu, 10 Dec 2026 14:31:15 +0100
Message-ID: <20261210134032.071905225@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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

This is a backport to 6.18.y.  The offset reset for a cleared key is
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
index 1ad1754a95516..b982002c940c3 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -25,20 +25,24 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
@@ -62,10 +66,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
@@ -187,14 +193,16 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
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
index 232768f1b24f1..6ee85a520fd13 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -385,6 +385,8 @@ struct nvmet_host {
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



