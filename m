Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384475;
	b=mb9F0OPW8dpNflMzQvgMJoY0736nPdx5gpFA8qAFGkfuaoBlDpiJKTKVSziLMNv8NH6o
	 HWmc/p4SkafVZ55UJO0J1yAuPLS6yRcDeQqFw4wsWa2HmU7AgCxwjkyGv6gGqpxP2888x
	 lftJjx6q3C8IONOv+y3z4bYMRP1bhLf1pfFgHEGw4shkh6aSyiZjGpN0E0KE3HW3osgvC
	 fTDwJMmIcFm16mz1//BeNs3NJInsax+GIaKsU1CuYtwF6pzV2spfrdPSuyfGL97aB0F9H
	 5mJIPgPcS7ENzw3+B6YeCMK6BFWfDY8xeh7HFnHOV2XNXr+XlnLv6zOxAsi3zSMbiPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s3Kf+AhPbCrsq/Vv1kU1Iyy0HnWwusafy+ThH05kgoI=;
	b=CGUqyLQqmiQ9n+3TFNdIisqJdWUDc/L+Q/pyAdnPQHhzU/uM5CQXnRIgA38rBW/S45cS
	 ogB8D6hvadsHF41pL6bgeauxrd32CrOUunNMhT3nxHdmY9XP2fNNCyp0rjEU2xE5QO7MJ
	 I2vpE9b56Mzw6IPeDL62xBEHiUFeITT69I86dRUTnF4sdKGBBFUXIJKOvDjf7KWzgThJd
	 nD49Ls7hXCczVkpoX2uqY58/yOcmn2uWd2FMwhARtlpnv7ocztavSLwsycSr6C8hyiIxu
	 amOFnLo2CUT6xkslHdtXgImz/thQWcYR1IAE/R2fxWv9PqT86zluxwiF7mvZrbT2toQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Hd/8j7ch";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46502606A335;
	Fri,  4 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hd/8j7ch
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24C51F0092C;
	Fri,  4 Dec 2026 11:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384475;
	bh=s3Kf+AhPbCrsq/Vv1kU1Iyy0HnWwusafy+ThH05kgoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hd/8j7ch6jta/V5oG7PsGIfRRV/hGnHv6Mrr4NxwuK3sGJmMoz0UYP5loWIgGqX7W
	 AGlgjzHZgPEO283ky+W82LOF1o9O5DWQFTw/y8hYlaPWX8+9iyGd5fWM9a6dSvtKOi
	 15nN3fV9abGjkrsiiVRxNOUEVqAQyWp8S9Y8cnIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0167/1167] drm/nouveau/fifo: map Kepler video engine contexts non-privileged
Date: Fri,  4 Dec 2026 18:53:14 +0900
Message-ID: <20261204100706.427787225@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 0820004c342af7ca1b01d0b21e0d5d99ad5c10eb ]

Since the engine context rework, gk104_ectx_ctor() maps every engine
context into the channel's VMM as a privileged page.  The MSVLD,
MSPDEC and MSPPP falcons on Kepler fetch their context with
non-privileged requests, so the first method sent to any of them
faults and the channel is killed:

  fifo: fault 00 [READ] at 0000000001050000 engine 10 [MSVLD] client 0d [HUB/MSVLD] reason 05 [PRIV_VIOLATION] on channel 9
  fifo: fault 00 [READ] at 0000000001051000 engine 14 [MSPDEC] client 0b [HUB/MSPDEC] reason 05 [PRIV_VIOLATION] on channel 10
  fifo: fault 00 [READ] at 0000000001052000 engine 11 [MSPPP] client 0c [HUB/MSPPP] reason 05 [PRIV_VIOLATION] on channel 11

Before the rework, gk104_fifo_gpfifo_engine_ctor() mapped engine
contexts without the privileged bit.  Restore that for the three video
engines, and keep the privileged mapping for everything else.

Fixes: 8ab849d6dd4c ("drm/nouveau/fifo: add new engine context handling")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Link: https://patch.msgid.link/20261103221529.585436-1-rosenp@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
index d8a4d773a58ca..1a5e54f5636ed 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
@@ -180,6 +180,19 @@ gk104_ectx_ctor(struct nvkm_engn *engn, struct nvkm_vctx *vctx)
 	struct gf100_vmm_map_v0 args = { .priv = 1 };
 	int ret;
 
+	/* The video falcons access their context with non-privileged
+	 * requests, and fault with PRIV_VIOLATION on a privileged mapping.
+	 */
+	switch (engn->engine->subdev.type) {
+	case NVKM_ENGINE_MSVLD:
+	case NVKM_ENGINE_MSPDEC:
+	case NVKM_ENGINE_MSPPP:
+		args.priv = 0;
+		break;
+	default:
+		break;
+	}
+
 	ret = nvkm_vmm_get(vctx->vmm, 12, vctx->inst->size, &vctx->vma);
 	if (ret)
 		return ret;
-- 
2.53.0



