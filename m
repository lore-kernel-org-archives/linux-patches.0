Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916116;
	b=JLuBSXXsg4DktBTbcRgeGk0rNkjdBOXFiSPRwyU6LzzYszpd80PJMiwesXBfKeFvkWBh
	 SHHm9JzNxPh0ZNBK8gPdAO7JgnlHxMKfWo9Uys77Ds5ZX23ajh8clm3jifnyMnFLOm4Xn
	 sesbcJhL3/5q75Pj6PXZ0TXpB17U3wLtvxs/KsM7g9oeLUyj95+FcEzqJZQimJCyy0bVy
	 vzHgFFtJOiK/IyqgWuR4jRZ9Ofy5aFjUA9gOivCpOgYgu1qYShTeY2PfcNP3xg9ouh96+
	 4YVmG8UbVMStyIQD3EOsq9yzqHYK/6B8jzexDCZqptr7t+05A1VrLHLCCz2UzkC/hyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DOzBeUzdrhYwaIBlEvpoxGk873ZtEH+7PZtWF87OiIM=;
	b=JzmW3FzdR8nbD4Oz842QXPbrce/LlRwnLt2ENBf4imz64t+RFSOv5eLa9Qs1CgnD1qxv
	 toYPwDdER4G76Sd2X/i1CtdMt2ZMD+Csdj8VvRMpfGPagCPuBCe9LWcwWM7o72v/t4fua
	 zhyJYykQaOLTQN2IaBBVN9qAdmZntrfx9a3QLxzsS8Ym7QvoIh5TX7JcWx5YTmoVfSJ3f
	 HdsxfZfGJHDYTacGlaDdeta9UurkMDTEixbf8rlovHRHAhQJTA70kDLPT46vjThCaJXEc
	 ZuhTmqGjsSUbx5vucOCIDTC1hky49roG+PeB1+dU0no++MoRfM3MWN7Erf6KBjXTKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tcJV7WaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB36606A325;
	Thu, 10 Dec 2026 15:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tcJV7WaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639281F00A04;
	Thu, 10 Dec 2026 15:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916116;
	bh=DOzBeUzdrhYwaIBlEvpoxGk873ZtEH+7PZtWF87OiIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tcJV7WaS/jC04pnqwXigLTmKWb7jUP9y0melLv53TFIDXY3T/6BwdjLOySo2kMpYA
	 BFwlSnKVySrfyR7oytQNmB2qs7QUdz08lsFcLxRNFZE7MBRaVgj6Nsrzs3fFiFifps
	 BNK6xfEudOsqJzqL5pkl8secbd5bjiQHovKMIdn8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Christie <michael.christie@oracle.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 264/502] vhost-scsi: Allocate T10 PI structs only when enabled
Date: Thu, 10 Dec 2026 14:36:52 +0100
Message-ID: <20261210134030.200049215@linuxfoundation.org>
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
index 7b55a9a9248f1..92d466e7be841 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1671,12 +1671,14 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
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



