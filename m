Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869899;
	b=SaSYvZMLn18+31nYw2S+HCHEyjLPo6GP0PG+pqTf9PezigGGPFDNLn6x4XZHaCPhdukZ
	 wf5kaI+efTorNrWDaoDStGWJSTUGdmNvoUxpv1goo17hYAGr8R73d5p5KwdCq8JbztNSV
	 MbgzX6mKKKsBBTQkX46I0YohPdwOZjRPUOVyMZmJTa8YlN6WUCylu3Fl/EgWfWNg1FYym
	 2G2PuueSwE2J2ThSFiBduBcEMeLK28av6LOXx8g4HTRdB56D5vM2LEUWlLWWa9lyTGM2b
	 ttZbV3PY9ygY2HpLURRn7Vk9djIKVH7helSzRCD7s0GUPLTFCBxBLquJgaGrDwg0XbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xVoiFM5eGwFVsZPUDOi8yKGdatzoOJBczMC2EzFvOps=;
	b=rkeObErHMpLagrBZG2IsuB69bCNS6xhxeVOm/X4O/OgjpccV5vv2MMBa623JkQHjqJDY
	 gYJJF/CqE6bQzz8M4Tbn2ea5vd/sM+v/ru7X7Y/Hn9k4QnMIjZG0CQgZYUmvEZLM1DyFK
	 5V940ju53YE6PfRX/N6kpETKD1Lggx+ky3xJXPq8rrHy8Axa6N/NZ4wbhIbx/FUbxPQte
	 Zx91snQjPg6f5DNcSOdClo1UUVgKugKaQI59rgmNKjdIKuv3In0bruFWZHMyGDwtzFWaC
	 hLCgTVhtjDsSex3p094ykGWIVQKasWKofk98jLaIeJS+rmVDaSEZKlv42+FpOSN9x6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTrXchRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC54A606A31A;
	Mon, 21 Dec 2026 16:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTrXchRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AABD1F000D9;
	Mon, 21 Dec 2026 16:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869899;
	bh=xVoiFM5eGwFVsZPUDOi8yKGdatzoOJBczMC2EzFvOps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NTrXchRqsuyDx9Ls3gCiQA++J4b/ZnCGXV2J6jFUiTNy3nFyYFp5gaUKT33qy0Vto
	 3jrnf6xMgWT5Fuzqif/8/DYS0OI9//ot5x30ydxTATbJex+FxctnBipjNs2DZB0jH2
	 qqmA6vY0GzDyhES6R0uawUVtm4GxSC97xDsAVwWw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	xiongweimin <xiongweimin@kylinos.cn>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 219/336] vhost-vdpa: reject zero-size unmap
Date: Mon, 21 Dec 2026 16:52:40 +0100
Message-ID: <20261221155108.464481411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: xiongweimin <xiongweimin@kylinos.cn>

[ Upstream commit bae294990b2e58def6427b01d6eab60407f912d2 ]

Reject unmap requests with size == 0 to prevent iova + size - 1
from underflowing to U64_MAX, which would incorrectly unmap the
entire IOTLB range.

This fix also covers the error rollback path in vhost_vdpa_va_map:
when the first VMA lookup fails, map_iova equals iova, resulting
in a zero-size unmap that would otherwise clear the whole IOTLB.

[Fang Xieyan: acbf36deb53d ("vdpa: invalidate DMA mappings before
 releasing memory") made vhost_vdpa_unmap() return an int and
 moved the set_map branch below the range calculation, so the
 guard returns 0 now and sits after the declarations.  Added the
 Fixes tag.  No other change.]

Fixes: 4c8cf31885f6 ("vhost: introduce vDPA-based backend")
Link: https://lore.kernel.org/all/20260716030238.124368-1-xiongwm2026@163.com/
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: xiongweimin <xiongweimin@kylinos.cn>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261201091722.46805-2-fangxy@xiaopeng.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vdpa.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index ab7cbff4b8c36..958e7b5cf53bc 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1118,6 +1118,9 @@ static int vhost_vdpa_unmap(struct vhost_vdpa *v,
 	u64 last = iova + size - 1;
 	int ret;
 
+	if (!size)
+		return 0;
+
 	if (ops->set_map && !ops->dma_map) {
 		vhost_iotlb_init(&new_iotlb, iotlb->limit, iotlb->flags);
 		list_for_each_entry(map, &iotlb->list, link) {
-- 
2.53.0



