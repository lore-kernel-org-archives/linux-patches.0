Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914632;
	b=1ztUClWsOC0CVNf64XsYvXrYI5lluGqCAvBgqaPZ421rGPQCKdk5UZpXrHFD7PLT0CX7
	 zHqqWz/yGs5bmo9BxVmTWOSGxEOrVjHHnAaB7kn6bcjya6fzWT1iUYhmLKpIFx0ho9I7n
	 lER8iC57Y0CAQgxuW74Mg3NgJmFJXX+/tzoH0/q9VP/3jLGf3YFFIQP69biwOxJuXComT
	 /2z4SN4ClLte+H1BzhqmR4xw5SpVN85jbV4gESMYazi+RV85/21+p5VKn1i5uBT/8/C5P
	 rcohLydHwIw9KX3HKPcFi2djF8ct/xILlbavSaQC0l1eqSp0HpllNtcaEuSmL8RQ7dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VMrSGm6a/kFquuhkax8DIlyWUFVUzEKn11At/aQnFP8=;
	b=LR+qC1HscJjeyftmzi8R55dmbyFQPRFMe/V7hrXprIYI2GPb+ln47lcsOzH3GUVProto
	 go754qJnJ2N8VHLs4eQV5x44eeQiiC/WlgH+XV9VYAL/EQMFWboTgyKMKslVSkYxVFpT9
	 Gy8Cpc3KfF6FdJUpI5xJkOzgKdNpfFGF2/K1SNcgkbgAjaqoo+canpLt3jH6Ej3H74nwG
	 6Ybe6LvBpeVANf+vLfnIlu+1+tkkFPrVIaMAmTYpR9mNBN/V9sXpJbPBbq8NfUovWV3X/
	 GRIWSzPUJKL9eLtut1k1+/vOfUqQxUiKtjNA0bYEMzZkos+u8oLx2bNsXTkWWWDpnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2VIDrgHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D67C606A325;
	Thu, 10 Dec 2026 14:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2VIDrgHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C4F1F0092B;
	Thu, 10 Dec 2026 14:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914632;
	bh=VMrSGm6a/kFquuhkax8DIlyWUFVUzEKn11At/aQnFP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2VIDrgHbV0/sw27JylXJqfQJ+jc/ssCEASRBk0X91Q50I8AEiGY2Rz7pSU2mKJ2O2
	 wygXhG4gduL3UTPWagH0Yv7YtNWXFtR/jjIyR8jwixEuQQL+L9tH+T8Vt2eA6QjCQB
	 OHnNhcPso4WUjRt4eM1JO9Ho9Ufffjz3KKx7O3O8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Christie <michael.christie@oracle.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 336/592] vhost-scsi: Allocate T10 PI structs only when enabled
Date: Thu, 10 Dec 2026 14:36:47 +0100
Message-ID: <20261210134040.922790106@linuxfoundation.org>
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

From: Mike Christie <michael.christie@oracle.com>

[ Upstream commit bf2d650391be508dd8b5e188b65ed32300cf3489 ]

T10 PI is not a widely used feature. This has us only allocate the
structs for it if the feature has been enabled. For a common small setup
where you have 1 virtqueue and 128 commands per queue, this saves:

8MB = 32 bytes per sg * 2048 entries * 128 commands

per vhost-scsi device.

Signed-off-by: Mike Christie <michael.christie@oracle.com>
Message-Id: <20241203191705.19431-3-michael.christie@oracle.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Acked-by: Stefan Hajnoczi <stefanha@redhat.com>
Stable-dep-of: 1f5bc40e33d8 ("vhost-scsi: do not count PI bytes in the data length")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index f072e0f7265cc..0635cec5ddc53 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1734,12 +1734,14 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
 			goto out;
 		}
 
-		tv_cmd->tvc_prot_sgl = kcalloc(VHOST_SCSI_PREALLOC_PROT_SGLS,
-					       sizeof(struct scatterlist),
-					       GFP_KERNEL);
-		if (!tv_cmd->tvc_prot_sgl) {
-			pr_err("Unable to allocate tv_cmd->tvc_prot_sgl\n");
-			goto out;
+		if (vhost_has_feature(vq, VIRTIO_SCSI_F_T10_PI)) {
+			tv_cmd->tvc_prot_sgl = kcalloc(VHOST_SCSI_PREALLOC_PROT_SGLS,
+						sizeof(struct scatterlist),
+						GFP_KERNEL);
+			if (!tv_cmd->tvc_prot_sgl) {
+				pr_err("Unable to allocate tv_cmd->tvc_prot_sgl\n");
+				goto out;
+			}
 		}
 	}
 	return 0;
-- 
2.53.0



