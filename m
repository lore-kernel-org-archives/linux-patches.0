Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917237;
	b=na/VFuN4ZltaYj9CGAqPrMO68q/ZEhLA30IWCHd2PuV7W2gGVGkmM5DcZpMETQAUQi7r
	 H0OpFNlq+kx0QqEtBwhYifPw3rsmACSzZqoanK90yzfQipvoAnln/6/Q+peBUAvW8/BBB
	 nKDOgFLvHOMy8GnHahAe/RpzR/I2j6+HWRi42mcaabeNoa7DihphQXuvm4Tf+rYX1ueCz
	 K6/oiCylr+422E8E3iI8VOAiR3ion2qevZTDFpe55x+a56RpmswwPppeBgQFgqZqVeQW6
	 BSPy4Y0cnBW27BD+iruG4QW03wSyfUy4qDANKSIKgWvYp+Ty0rG1d2dMxpN7xZjJFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F2O3YUS98CQ+QRMblSRwnL0+VugOC8nwis1K2wYwpTo=;
	b=EsDibTCq85coigK5kPQTaIX1ExNEzuIsZuvj21z0KuEiGZZycY/t0OglrrsfXM1plboG
	 /qVjxobNp9q+Ncin121ZN92LRmFjq+ZcQp4pGaUm27TAUCFE8Ymch/est4lt0fVSR1Ifc
	 DPWLvKlnE5+BW6J4U6zt/6Y/HYE9kEldllNV44zg+rCEyJNcOlaT7+CZsPOTCKfOomlW6
	 xNwWkfwhiD/X31Y755783XrNH5Sl3JpK6bE7CSg4llxtWcfAeN3FZMxQBYMwkcywi0Iij
	 381j8gOkBZxu8A4pIyH8JvYPqynEAMdmWRpt5p6FqfviSQmTsm62zKeQxNoGvcaLJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EASvJc+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD60C606A327;
	Thu, 10 Dec 2026 15:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EASvJc+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D1B41F0092B;
	Thu, 10 Dec 2026 15:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917237;
	bh=F2O3YUS98CQ+QRMblSRwnL0+VugOC8nwis1K2wYwpTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EASvJc+E7aQfFuzXOnd3yhqdYifmfX0RkqiJ2NminWXcNZFabBxs8EGabR3Z76vRr
	 QTL7xplAj2SDenwfGhKIXAdjVLoMpdPiprijww+p7KPorPctJyAd6Ah99f1twTrsGV
	 Ts72lHdU8g/WNFJXBTe5Xd3KuZjpNIWu3zOa7hs8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hannes Reinecke <hare@kernel.org>,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 160/443] nvme-auth: validate DH value length when reusing a group
Date: Thu, 10 Dec 2026 14:36:03 +0100
Message-ID: <20261210134024.320032196@linuxfoundation.org>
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

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit 5cce12122887aec39b5b9d289cd058c8c5ca2d16 ]

When a DH-HMAC-CHAP challenge names the DH group that's already in use,
nvme_auth_process_dhchap_challenge() skips the DH value length checks.
A challenge with an empty DH value for a non-NULL group, or with a DH
value for the NULL group, then returns 0, even though the same
challenge for a new group is rejected.

Run the same two checks before reusing the group.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook).

Fixes: b61775d185a3 ("nvme-auth: Diffie-Hellman key exchange support")
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/auth.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index a6dd41057737e..e72df4e0c9f66 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -230,6 +230,19 @@ static int nvme_auth_process_dhchap_challenge(struct nvme_ctrl *ctrl,
 
 	if (chap->dhgroup_id == data->dhgid &&
 	    (data->dhgid == NVME_AUTH_DHGROUP_NULL || chap->dh_tfm)) {
+		if (data->dhgid != NVME_AUTH_DHGROUP_NULL && !dhvlen) {
+			dev_warn(ctrl->device, "qid %d: empty DH value\n",
+				 chap->qid);
+			chap->status = NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
+			return -EPROTO;
+		}
+		if (data->dhgid == NVME_AUTH_DHGROUP_NULL && dhvlen) {
+			dev_warn(ctrl->device,
+				 "qid %d: invalid DH value for NULL DH\n",
+				 chap->qid);
+			chap->status = NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
+			return -EPROTO;
+		}
 		dev_dbg(ctrl->device,
 			"qid %d: reuse existing DH group %s\n",
 			chap->qid, gid_name);
-- 
2.53.0



