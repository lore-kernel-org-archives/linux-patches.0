Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869074;
	b=qABDFu7Nla/ar/iSbxsQTubHTyzwCFhSRD9dsuhUXVHUm/mQi4b1ZgQqQGcRViXYVLhK
	 uTAaaL7Z+4MXzmbIcHXwIYn97qSkn0aKfgtu3SAYU3Vcl+R7T83gtNakxMQxJsQBZg4gC
	 Vr/Ixolb6KDl5eGKKapnd3DaUgRTcMf+Cfeho3q55Xktk3YdsMH4SRpWAGBKZh00bF90H
	 AVwgN4x0f5rMBEdNXETthsDZVxNl+KZYrPQOi7flf9fUX3MLXKI/Bh1siFxbBJC59LM69
	 EO12hPx5BL5bnVRnZZA0s//ctyvKbaa1xbdwk6rIvVoojEhAhhDF5UJwiUTnXhrePXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RInTH+ah60LeUurgpgaXBklBJ0VLY0//OoJoWFiU7p4=;
	b=PK6Uej5so03HIRnvga8LA1H52BTNV0Gf6sX4vwW+DdYjVcAlt9TBF0CHbuAt4/kKULJ/
	 UIvGDwW8acdPQnqFC+5WAEWm019hzlRMvWmTEbqf4vBw14CKaktP3SxgUq5dmzFLbtUqn
	 sUDFyCuxHF5RpI2N3iyg+6v/xvHyriw/7zBKLHlzpAhd1OTpDgxpG2+WkArFtiZORfh5w
	 ndQr3GbdltpPDpgo/wqCRk4mniBoqW7vQRCMhaqEK48PMcxbJsLxd6d/SoOBmHtwU0+ju
	 b8YlhM+1ZKRFARMholBdpwgOje3uVuYCmxC+XTRJN/5eVJaLy7lkvTMXxXYXT/4xkxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zsckAH/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1983B606A33D;
	Mon, 21 Dec 2026 16:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zsckAH/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2351F000DE;
	Mon, 21 Dec 2026 16:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869074;
	bh=RInTH+ah60LeUurgpgaXBklBJ0VLY0//OoJoWFiU7p4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zsckAH/v89dfCxqlP75O7issyd6nm489HKkhP9eY/S5gmTetw+HfMVZw1rxAtHJVC
	 HnXCdn64ebM9/v20cR1QVYBRGQcsS7X10wZnVaFBaPMN5+m79lmZdNqhLOkEHEm2Pv
	 67J8h+d9Ya/V6Lklqe5ZZT8zFpULS+axZwwXAV9A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 250/359] drm/exynos: hdmi: free EDID on connector update failure
Date: Mon, 21 Dec 2026 16:52:30 +0100
Message-ID: <20261221155111.862424277@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 0b887e0fb612359240b8eaa39691543934c7bb73 ]

If drm_edid_connector_update() fails, hdmi_get_modes() returns
without freeing the EDID allocated by drm_edid_read_ddc(). It's
an unlikely error path but nevertheless possible and should be
cleaned up fully.

Free the EDID before returning, while keeping the existing return
value of 0.

Fixes: f6e4f57fd90dc ("drm/exynos: hdmi: convert to struct drm_edid")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index 1db93ed5873d0..dc6d584e01157 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -893,8 +893,10 @@ static int hdmi_get_modes(struct drm_connector *connector)
 	drm_edid = drm_edid_read_ddc(connector, hdata->ddc_adpt);
 
 	ret = drm_edid_connector_update(connector, drm_edid);
-	if (ret)
+	if (ret) {
+		drm_edid_free(drm_edid);
 		return 0;
+	}
 
 	cec_notifier_set_phys_addr(hdata->notifier, info->source_physical_address);
 
-- 
2.53.0



