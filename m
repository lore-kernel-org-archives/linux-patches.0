Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869894;
	b=eIw7MWIcWNfsQ/uQoZDMQNyAxqZcJEAaq58fXfe1+y5vpk99DRVrm+G+XMSMVRAR5htY
	 l8nrrrQE64kaNH+ov8pTbk+Q0bmle/C51c2Tj/P/Cfm6SIAN4NSSh/n3KHlYzmzIdwC6h
	 vBFsj1O82RVXwv+LbvyHPp6vtgu9FKlKwHcDEONYM/7idkAYa/6tuHOoRT6xyOeFF+Hiv
	 3wGg/dt5iI/BlWBfAgVuzRzQHXOsr8GPiLQrkIBViWvQ4QCFigsfO7ZzirDUzDC7GFMFH
	 0z9VUexgu/tfAla9LxotVZNS+EpYa7in680npPeiqRjJUUS/G9n8VjF1mWZdOWgijmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wIxaR/6LmoWMKnrDBPUuHBD1s0jmDdoNYu2aSzV3kO0=;
	b=RAK9uzlRUXls2srUN95wqCnK+eOiHNta6QyvGD1lNXD7/3x09Q3ys0hCX0mCitto9kj2
	 tfpVUsdO+9r2YL7hnZCy++bv98eqNFS6Hz82hLUiAw8baoY4F0wlXk2cgM2CBLVIz9Ix9
	 IhAVz6eit2E2N8ydmjatv+WNvD5qdspAqx2QPdotlPeO4hy6/1gsjk9KGVymjMQ/OHozs
	 CrZuZ/BIwARIQZ3hyEDMqvWHrf3zuliPbg9EhSVqkIKAwuJoZM3iH1N3+pzTICWduVUwY
	 gNDi1oRBCvLh0cybbVNQQHCpe4AJgnyNB6REj/asvGSIsjcjYBz4YeMYw5zct/SUpBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDGl+H6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BDC606A31A;
	Mon, 21 Dec 2026 16:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDGl+H6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D24F1F000D9;
	Mon, 21 Dec 2026 16:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869894;
	bh=wIxaR/6LmoWMKnrDBPUuHBD1s0jmDdoNYu2aSzV3kO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dDGl+H6BuqQzgFdnrQ6NVlx7l7epcc9OTOrd27+tfgTONmT+qGxAEtp5qcNfOus24
	 3I9cnh1PzPDlTja2plqByPQAkliwOq/AeKtSOoZZH/Vo8/fP2faVy6i6ION5Gq/2QD
	 7W7exhAwvKApttfHNTFTyCOqNFRGVMGFXVUpvh+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 217/336] drm/exynos: hdmi: free EDID on connector update failure
Date: Mon, 21 Dec 2026 16:52:38 +0100
Message-ID: <20261221155108.418999784@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 01813e11e6c6c..6b7980d505382 100644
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



