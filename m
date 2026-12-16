Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439090;
	b=giK9n5CVKXyxk8hpOaRoZzCSupiz0pwJ+XneK0k1hVzmAq6azAQCDjkWFGibmaBfy1T+
	 mQydHyHaIfLoklKk8PHCPyeqLbfg986+jIAkf9yZbvm2rr2hwg8wor1giFhP/511FwRYl
	 0GMW7em86Q1YiCTNaB+OeYtM0CunwFrlYKfPsMYcoUzthmtqugUVmNPgqRaSNpv934HUH
	 B9dinmbANAg6ZlomOtzWga9bCWS+8QzoM+qcpttwdhdOLc8C+MyYX/9VHWNTmdFTzT8yd
	 WDpQFopRMuIkZxXJADBFJrXdGJcGa0zLGYhn625UjlOIPmo/EqfxT5YICCfdy+0qIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7rCpBocc1CIkgG3TSJ7Nbjxl5KlBmJZ7QeBiJ9xtX4=;
	b=uCGVSQrtSPcUY/IxAOxCtzVM8fFfmBhRxLsubaW8lwnpV6WPANCL7F0t55raFFpf08T4
	 dkSwWoAYiiT+d3i8WsugzskH7Dme8keX2Rkkecfq9HcRUw+UpoP+bhR72nDXm/pNCL2MW
	 iCo7QecgXtgqJtFDziuAzkfIM7tuZxOSq3glJezvPr96vBF3bA6GdFunJkA1JOD/MGQha
	 pWOQNvcvP6QBf0+wL/VWWZYS4+6hQj466mVG0kJva884rlM2XTvXzjcmDMy2c0kFFMoc1
	 2RqxmdEkm0HHuHtKqxQViQGnjnneMdy15p0hXKylSLHThyt9fzR3Z1GC0VobrR5d7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Ps2ip61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBB3606A320;
	Wed, 16 Dec 2026 16:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Ps2ip61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24501F00936;
	Wed, 16 Dec 2026 16:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439090;
	bh=C7rCpBocc1CIkgG3TSJ7Nbjxl5KlBmJZ7QeBiJ9xtX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Ps2ip61abrlJgoeYK5X/pcnzQGbWRMBaGOm+9XYvmIppHt3TOD/ojA0NoxqLpH04
	 tr62AINw545hLSVPFqa3cg1iv/fq5mWGXEE5OxPiyrBj+eO/pJjOQweo1sU0xSyjXG
	 VpFbwn9yOdkcn6hJ7x7CYVtiYODU7Tr5GkZ90sJs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.18 574/986] drm/mediatek: Keep the mutex node reference across deferred binds
Date: Wed, 16 Dec 2026 15:47:13 +0100
Message-ID: <20261216145342.665408340@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

commit 1b1dbdb20548d5f100b00ac14eed793196a9d2ff upstream.

mtk_drm_probe() acquires private->mutex_node and releases that reference
on probe failure or in mtk_drm_remove(). The component bind callback does
not acquire another reference, so it must not put the node when the mutex
platform device is not available.

If this bind failure propagates through component_master_add_with_match(),
the probe error path puts the same reference again. A bind attempted after
probe has returned can also leave the stored node without its reference
for a later bind or remove.

Remove the bind-time put and leave the node reference with its probe/remove
owner.

Fixes: 119f5173628a ("drm/mediatek: Add DRM Driver for Mediatek SoC MT8173.")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/confirmed-20261105-38-2e09963f1b23@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/mediatek/mtk_drm_drv.c |    1 -
 1 file changed, 1 deletion(-)

--- a/drivers/gpu/drm/mediatek/mtk_drm_drv.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
@@ -644,7 +644,6 @@ static int mtk_drm_bind(struct device *d
 	if (!pdev) {
 		dev_err(dev, "Waiting for disp-mutex device %pOF\n",
 			private->mutex_node);
-		of_node_put(private->mutex_node);
 		return -EPROBE_DEFER;
 	}
 


