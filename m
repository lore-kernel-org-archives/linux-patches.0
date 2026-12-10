Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914396;
	b=FpCDHGsVSIBWuSWm9LCrZG+1PmrLV6VqEujnjPUU2Co6sM18K/SMRfIWBk6gkzzWIy/M
	 NZVKL/TsAWqxyJYq+10/aioWxyCF6CeiHdoLRjHs2ecOz5fb8li4cXe+t/xln8n+kZSpY
	 9MZEwNj9MWX8X6MjPw6nH2aXLY8Lz2F4wbQlujORjyiBCuuGU9uH1JVj0QvfF6/uOvPdl
	 7J5+XkACBEER49cuBR/DLFuMWPpk+5GjK54GvQ5w/8VjNMgJrJb5t9tzFf6GlQhYVz1u4
	 CwhqTv1o1fK0qmiQVtIre3rEdHhjh1Pz97HNZx3rpCu37TJBlbo/70xB4eh/Y+/BHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+e23IL0nZeB7iI6ZbKapvXfn2fh+s2RKbCHDCCXtVIE=;
	b=5aPDz7cAknyj3PmgaKNM/FoEt+xsh7DwBEPqJFRH/RmtU+nMXqVwtJ4HGd07XBMOlYqf
	 jjoANpm58h+DaiZzd8To9EPPJiYHh8MniDv/ZIdrmswf8qRpMnHJSEiTWg7cV8Wk3FMTD
	 YQVVMxhnHNyAiB+bJZmv7/jM5rRct1nH5eLBSfIizshPxCGZiUK6VhQZRi12VBo6+kbA7
	 NcvGI7oMa0fbHCjUMZLGDtnszl0bG3h/tP9y4n/izjwTmFdopPrhzt5qhJjto4yxEVi7u
	 Rf5obngccutks1Op6E8QABT/ojTREIsWXJBI59/m6agWQSDoLvNoO46LJQqrUw9SUxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKH5NPWI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742E5606A31D;
	Thu, 10 Dec 2026 14:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKH5NPWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E2E1F00936;
	Thu, 10 Dec 2026 14:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914396;
	bh=+e23IL0nZeB7iI6ZbKapvXfn2fh+s2RKbCHDCCXtVIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKH5NPWIx/7gySwHBpa9T8v0E4oD1M/Rn8MnOskuVloQBT2vERjApM8N2Nx9FE8Zs
	 5vLDNm/jCVuzgzzldfAq3Zpy40dHPKNelqyecspCf87bNjBhu+NV/UhjTQEwVJCSK+
	 SBMShr61jVkt2K3we16Q7D15wB9KQfp1/Jk2bPHQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hannes Reinecke <hare@kernel.org>,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 252/592] nvme-auth: validate DH value length when reusing a group
Date: Thu, 10 Dec 2026 14:35:23 +0100
Message-ID: <20261210134038.890270076@linuxfoundation.org>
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
index 9aeab36c2578c..662554492dfd4 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -227,6 +227,19 @@ static int nvme_auth_process_dhchap_challenge(struct nvme_ctrl *ctrl,
 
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



