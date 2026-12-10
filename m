Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910876;
	b=ElY4NAECFCEU/ytE5TCBQ4o3MuloHhjMrOdIkyNXngDA/KNJ0LvfutSjw6+fBMMelvxF
	 7RYURauyB+DYI3zU/T7v9Y7ZMOXcxj8+ca8gmCeJ+c8IXBaCWcYu9Gky9biTpKl+QySmM
	 LpI3Td05jjT4PxHkBOvbVnnkO7hRSBAAz72qrojOlm++gHjjqdRp76eQx608RPV4nzrQ4
	 ykokbPB31491QVh/ijNIULGl8Zx/DGIoKPBf4b9ULuL7n2fXdzVyzjEPLZdAAZ/qHcecM
	 uJyuKHwjisqAza/sNs0Sk4K8QeI95tE8MRNaf/xumWeQ6N++92uNWXF95mrobTU7TsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gXjSmwgbXSM18gaZhPmRT/rw0dsPBQh33p8avX5yahU=;
	b=VPs13PyeJxioVvOZ2yDwoFcQjo5L/I7NNHqNIxzkqd0jDKVsiDk37zqPTEgP1NXSgSjo
	 Xf0tqbkCKcRnRVKhD6JOvKfdd7YR/oACgFZOcVz2NFITIdYsE7hE/Eo5i79Jsmnoa8iA8
	 26o7IYeZwGI6joSm6YttsCtvxvAu7zLEI8vtPg9yMxHlMgrjaFzl2FeUK94MJK75FQRgy
	 8cbKl7QQfiIMDTNAqqUFgsSBrxIfG/glv9V4VCCcd3npbDca/96U5IvmcPyzP0u762OLu
	 SJ/MD8U4adQLMXvU7rXtSzd1wql10/DqAHs96GjSKgVY7vD4FeiphWRQIA3J4IRheag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XN1Vhb65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744F1606A32F;
	Thu, 10 Dec 2026 13:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XN1Vhb65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CABF71F0092B;
	Thu, 10 Dec 2026 13:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910876;
	bh=gXjSmwgbXSM18gaZhPmRT/rw0dsPBQh33p8avX5yahU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XN1Vhb65/AYQgj6bFoG8qtDu0fDbXoKLkM51jdsk59NGNzUVmTHPFD5IMnFj/TFZS
	 alfIjG3mRY+MHeB6PRr8w9VyiZuOrvKU3nWd9vgnAqF2aGWGMaFTuIA71nd6ju2aNm
	 OPSU0Cmgy/ITgNEoLX3xdyiehMnvhDr58Ub78QH8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hannes Reinecke <hare@kernel.org>,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 268/509] nvme-auth: validate DH value length when reusing a group
Date: Thu, 10 Dec 2026 14:36:55 +0100
Message-ID: <20261210134030.465823619@linuxfoundation.org>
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
index cbb38935fa227..59883e315314d 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -218,6 +218,19 @@ static int nvme_auth_process_dhchap_challenge(struct nvme_ctrl *ctrl,
 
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



