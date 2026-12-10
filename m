Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912234;
	b=5X7jnWaUxizwwMqlKDLOFRcYZkR2mxGTPmQkz6HdW+reXyd7D8h5g6+bYQlbqbydbnXt
	 IzXBLLVBDjAMpJYJmRCITrlxiZS0vr6uDXuLMhljaWybnbqlFFauA9/EWoe7Np9qCwfDu
	 cNZMXA1cnrb+GffjXNZhrIJ14BDUTtbPomLS+COrNpKaBs654qvSOPsg2KmvV19iPzPzq
	 3AM9krIMSoW6656qWS/zmfKoip6+hRCbqHEba7H9dZSE3yDQDnTllnAmqYfTfUeT6tgOv
	 uBX2j4SNtFQgr15m7sRoRkVrGUQvYS8i9eofFWHMsNricZTrD4QbMHFlyTtsu5ULcHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j+wQwJ+Xv+kqDXpc0B1eR3IyRKIEi5DBKKWgikky0XM=;
	b=hb6PlTNTIMt2S5xk3cUAaMU8gvZ3fVuFPiRHSVQ52eCwI/XvvdBpqkx3qiV3Ao4uxd5Z
	 Dcn+fKANFo/Ozy1N33lVzYpT4waEvkVydDuAyRuUIJcs53nLpR581rllFMUpy45f96y3G
	 j+1VcHKtgWUxHNv2+qrhGORBjmGn1IHVZGetCdLdKyLCgOMzU1No+urc/h/n9PgdzMqGj
	 mLsH3lsSz/ViwP9rRaeVafB5EIozyaSsU8yexzRRrQlbHjcFe4bNi/bom+T72GrZuwOnd
	 bOo77gOCjTQlRwvgZnD445AdSC9I1aEf42tAh3BO9z92HDTC28T6jg5w0K1bXNGmxlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KCu32pnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309FD606A31A;
	Thu, 10 Dec 2026 14:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KCu32pnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71A1E1F0092B;
	Thu, 10 Dec 2026 14:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912234;
	bh=j+wQwJ+Xv+kqDXpc0B1eR3IyRKIEi5DBKKWgikky0XM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KCu32pnNpWs8F8hfgFOObGS6WnceLX/JyivE/67l8ZlchkZcd4lgtT8VGh44nT5vy
	 1VuW4FDmMA5fqxgVAWhH+UmcL07+yO0UWyhVCABCzRZI5mvDYQsVprGCrN/ddF10qg
	 Dy0iUcc9J4IwDEZmP6Bvj4MCpE5+sEMESi+DrrqE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hannes Reinecke <hare@kernel.org>,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 243/588] nvme-auth: validate DH value length when reusing a group
Date: Thu, 10 Dec 2026 14:35:15 +0100
Message-ID: <20261210134038.332086605@linuxfoundation.org>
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
index a64ca50e925fa..b68315fc59ad9 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -238,6 +238,19 @@ static int nvme_auth_process_dhchap_challenge(struct nvme_ctrl *ctrl,
 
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



