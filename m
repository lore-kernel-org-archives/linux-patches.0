Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386948;
	b=myEVtAWH2toX7UOXqq/dfDOy+qTHs3F4bB+Wfo4oQmf+HjxY/ZTu3LQEPPw/VXHdkf7e
	 AXQx3amo8/UYhZWFtz1e8PLH50Wms2Pt6CaSsBTw+1d5R1ooUoSS0XfRVDhPRP3cjd4BR
	 XgjGful6N+7FSuya/KKSdsnVgjj7tkj2Gf4FyP1FtKtmCZ6BsMPzXof3yFKSvq/l3gC8e
	 2RfOQEnBuMirpvt7fHYBw/OtCo0Dzic02h2G4ey0iR5fLMwNdr3HasB8b28O2dZVwALU0
	 Dk+5T3Xutbq81w4V6yOnUR/InaHnsp/aP9gHKxTo+/teAZ+3XbeAk2Wo7iLHs5aGFFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xCvhVZVx4AZQMu4qwGL6+A7L9N6On/eYMiqut6kddvI=;
	b=fAK2rwkLaeNdyug7uSx/bAI4WNCnIZzO3FW4xpjTsF3l5WXFXXIZmc+9tmJgW7VmLrE7
	 ccEgfybRgAjk0Z4Qdo6PBHPiToTOfR4JpUJy3irmFtVY+vB+dOs2oK1tdAAfvOfM1IijN
	 GkSnGrBeQBCDmY1K7SBhlpN9rmP72em89Orhn01lQadaz09201wR97hj1FBKjJj/YuwuL
	 O3sMEq3NtRq9nvN3y/C1WP6SkRdv5rjTiT9gLC5eGwGhbs4zowWg462sJaK8FlbmATJt7
	 hOIesPPXvwbnj5tc2MrkZ0Nija/MC5oBM9U0Vb3IX/wqSKceLv3JOOObqnd/7jRHcSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VamoreYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AC9606A322;
	Fri,  4 Dec 2026 12:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VamoreYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6441F1F00A07;
	Fri,  4 Dec 2026 12:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386947;
	bh=xCvhVZVx4AZQMu4qwGL6+A7L9N6On/eYMiqut6kddvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VamoreYA9CDF/O7pKDeSQTd4vfWqffuTFgR+37PxYYEGm9uYw3dGEKtF3T5Drds59
	 A+9+rZeHYQ/WFdR0Q6ZVSPkGwA2l1ZperGqhvmHwURpzELD1HDBUiZq3HTfvG5YsPs
	 BbtrSRcmQ7Zt6m5Si03tZ2OkDzohCv5/qfAA3O9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0071/1059] virtio_blk: Reset device on probe error paths after DRIVER_OK
Date: Fri,  4 Dec 2026 18:53:22 +0900
Message-ID: <20261204100645.935980283@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit f4f6e9a9cb349003d333f0776de94f12ac95b8d2 ]

virtblk_probe() marks the device ready before revalidating zones and
adding the disk, and either of those can fail.  The out_cleanup_disk path
they take goes on to delete the virtqueues, but nothing tells the device
to stop first, so it is still live when the rings are freed.

Reset the device at out_cleanup_disk, which is only reachable after
virtio_device_ready().  virtblk_remove() and virtblk_freeze_priv() both
reset before deleting the virtqueues for the same reason.

Fixes: dbb301f91fc8 ("virtio_blk: add error handling support for add_disk()")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260922211207.523999-1-oss.patchbox@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/virtio_blk.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 4e43de5724108..8e20eb74c0594 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -1157,6 +1157,7 @@ static int virtblk_probe(struct virtio_device *vdev)
 	return 0;
 
 out_cleanup_disk:
+	virtio_reset_device(vdev);
 	put_disk(vblk->disk);
 out_free_tags:
 	blk_mq_free_tag_set(&vblk->tag_set);
-- 
2.53.0



