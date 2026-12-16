Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435374;
	b=VTILOJc9P6UOzentXTrnED0gVb6rphpucd/jXjvky3ia+KBIYsswytS+AREcre6XqPLw
	 OKpuUxDHwipmyjhw4r/PfT5PdZFDYqbS35KkCcyvdk8Qs5ScydmxkgcPEIoHbrnk3bIRE
	 oTBMKj7uH3BSgcBtKTmZfYYcrPyRWZ4c8LVglFn4XyG7LB5DkO9XRgrUeHw9i7TrOtprA
	 vNC9cJpfiP7fHl4GgTba1Q7z20AjwrZ7yWaKBmQNvlUwvuDNmMFx3n9IuprSJEUP6ao+p
	 Gh0adm7dDqQNvfU8Rd1F8rMlgE/vKAlSM2CzOWdQQtp3jgMdFB1V95wkhXUW7Bl4yXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZoFSkiOkhoAq3Dvmj41AUBd8FyUAsp4wseID8aybpqk=;
	b=ezZTWwYRs34FpWiYOu1YSdMSXE0yJd9Ua1PndC0qA+6Tf/t28HSCMUFiLvoNxlNWd0l0
	 7pYrigpwriSqSIDUTOU5G4YLqxHTCPVH4qeYhXLKQpdvgY6VVosYdwwjoSGTvlqjgHCAY
	 7qLXWv5lS3kO+1919J7QIDbhPtOSOoB4BegKMSDYDHhIFq3a8PAC0KAWzYQOvUgeJpBOO
	 7sw1a3xS0/+teT4ql0R9g9FaF8w0iiMMXVrCOMv+T+v/J30tC2UekYugL1m6W98LqHuEQ
	 gcFmz/SVGaKpzSW4vyXnryh6a+Jis9lHiaAG9OvBYROJ5fkKa2UnwhI/+eeHZUAgxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ccJ4aCHZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CBC606A327;
	Wed, 16 Dec 2026 15:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ccJ4aCHZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 412AD1F01565;
	Wed, 16 Dec 2026 15:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435373;
	bh=ZoFSkiOkhoAq3Dvmj41AUBd8FyUAsp4wseID8aybpqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ccJ4aCHZU4EXk0caSPk513maIk2M9hmL0jPfLhNi7VFOdIjX2OWG2wxgSsXkKfBmX
	 F3XhVIZQHYkT1mO4qZguC0lWZkLUb3n8dJNDAHqgPc2Bq4ntaj3XjS+YgEWbaWb1+9
	 ifi1y9CfYEECP3vemIevcegqrM/X5U5eegLQ7VJQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Vivchar <rva333@protonmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH 7.3 0677/1124] drm/mediatek: mtk_dsi: do not enable HS clock in pre-enable for LPM panels
Date: Wed, 16 Dec 2026 15:46:58 +0100
Message-ID: <20261216145359.681800981@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Roman Vivchar <rva333@protonmail.com>

commit 87bbe6b366074de03569eba380a496a08ff87c2b upstream.

Commit 76255024cadb ("drm/mediatek: mtk_dsi: enable hs clock during
pre-enable") moved HS clock enablement from mtk_output_dsi_enable()
to mtk_dsi_poweron(). Later, the commit 3e191eddbdcb ("drm/mediatek:
mtk_dsi: Enable HS clock only at pre-enable") moved the call to the
mtk_dsi_bridge_atomic_pre_enable().

However, mtk_dsi_lane_ready() explicitly sets mtk_dsi_clk_hs_mode(dsi, 0)
so that DSI panels with MIPI_DSI_MODE_LPM can transmit initialization
commands in Low-Power mode during their prepare() callback. Enabling the
HS clock unconditionally in mtk_dsi_bridge_atomic_pre_enable() overrides
this before panel prepare() runs, causing command transmission to fail.

Only enable the HS clock in mtk_dsi_bridge_atomic_pre_enable(), when
MIPI_DSI_MODE_LPM is not set, and restore mtk_dsi_clk_hs_mode(dsi, 1) in
mtk_output_dsi_enable(). This is a no-op for non-LPM bridges.

Fixes: 76255024cadb ("drm/mediatek: mtk_dsi: enable hs clock during pre-enable")
Fixes: 3e191eddbdcb ("drm/mediatek: mtk_dsi: Enable HS clock only at pre-enable")
Cc: stable@vger.kernel.org
Signed-off-by: Roman Vivchar <rva333@protonmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, NT51021
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261117-6768-dsi-fix-v2-1-6654a072884e@protonmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/mediatek/mtk_dsi.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -797,6 +797,8 @@ static void mtk_output_dsi_enable(struct
 		return;
 
 	mtk_dsi_set_mode(dsi);
+	if (dsi->mode_flags & MIPI_DSI_MODE_LPM)
+		mtk_dsi_clk_hs_mode(dsi, 1);
 	mtk_dsi_start(dsi);
 
 	dsi->enabled = true;
@@ -861,7 +863,8 @@ static void mtk_dsi_bridge_atomic_pre_en
 		drm_err(drm, "failed to power on dsi\n");
 
 	mtk_dsi_lane_ready(dsi);
-	mtk_dsi_clk_hs_mode(dsi, 1);
+	if (!(dsi->mode_flags & MIPI_DSI_MODE_LPM))
+		mtk_dsi_clk_hs_mode(dsi, 1);
 }
 
 static void mtk_dsi_bridge_atomic_post_disable(struct drm_bridge *bridge,


