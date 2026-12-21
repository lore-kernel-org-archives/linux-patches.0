Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869086;
	b=cNTjfXnjgLh/4X/NefPf9wMdVauGq8Gjy52JaLGfgvSJ7M/EqS5izzatACspFeg2noZt
	 dHfbPgMCw69iftErtE8RjBc89gEqNvGXbH9oRsbkAph7Xyn2dEEKXSDhPKW0br+v7Fev2
	 FLKTSe5WSW/yKO6ZxFI6Cc+/8m9uajKvmukdCPUnfPumj/RdU9j9BqYzMkIu+2r4UQ0xt
	 mBOlm+ebYypDZRvWED58dTmiORYwp7o2LFlkmCVylqc2XxhkB0GJcKGNOwtRql8p9ZgON
	 J8uv1x+1iPl3ymhkTEr7HTwg8en2pjgnzWLmP0NQNxcTQgElKJXHlXDwFEGyXGI82uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869086;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zJYMGLtuWIboOLW1eKQgPYbQUiNtH12CuF/75fu4fYM=;
	b=Y+k7XX3vcnqhpcEi/s84Etd71ClIQIHFUbvFCS01GhpVs6xTPIQxxnM1PegZT+zM+3cA
	 85B/GoZ3XwSw0e4BpVMv9WKbKVQAnatpjFnlBi4nf98AEGY5usZnXKdFaaWV+jXgGdWqR
	 IETftTwwVlvzm/hm4aYvNlAjVT1exvSAPz/8XUZ5M34aRZSiEzKaPMxaeODwEP5tcDVVr
	 +kpQK5UrR3KoVop2qM9nDyqeHc6k3aYJDP7bf+JIPyUr8HxuJEaA2bsqmQSApNof6xRuf
	 /awoP/P/uwtRtD37XQ+nw8ObesUExNyvdBGR2zIdRXQc15Z1NDqFHUY2o8rw/Ocpd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sexmvR71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F721606A31A;
	Mon, 21 Dec 2026 16:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sexmvR71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07E11F000DA;
	Mon, 21 Dec 2026 16:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869086;
	bh=zJYMGLtuWIboOLW1eKQgPYbQUiNtH12CuF/75fu4fYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sexmvR71QCxF+33cs0awWO5leQF63bA1ziuUYYdxeW0Jvj+tjs6qx5PrSnYcVsk8g
	 oc2BH2i0niZLySu1Q5qI7zpT3ioORei8yqQtdr7js7g+9KjZmWMsIqCsO8B38zdKv1
	 /na6xo3427qVHQdkNr5B2LvnzBXV+MZLHdKVf5CI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	xiongweimin <xiongweimin@kylinos.cn>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 255/359] vhost-vdpa: reject zero-size unmap
Date: Mon, 21 Dec 2026 16:52:35 +0100
Message-ID: <20261221155111.975309496@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index f67c6860fa736..c641f23f000e7 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1120,6 +1120,9 @@ static int vhost_vdpa_unmap(struct vhost_vdpa *v,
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



