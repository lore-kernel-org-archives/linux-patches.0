Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435432;
	b=wFq3Niq9PrnWY3EMN9+WiqSojPrX6csK2SIGwNIn8o6yGxx9MW+vL7l96cgt/OZrAVzV
	 kS5wg9V6ZX5A2NBUqOIOsNbRF2oExJQ/OnXzn4Opifv5Vm9sdGuq0EWlssMt6ivqARGjD
	 Q9Yoi2QVaMmp+gJl/3SLI6CTVT289bGi58iZXas9kms8s9ZIqW1hWARrIqWGqRBYFIAhw
	 XRBBZv33RZLVje5ZmKE5S9NZx3zfWNjSGMRKv3R5sTUtsjpBCmJ+3+3v+qgccYq0xs5tm
	 sHnEUZj6ofq2OXGLfpEY+bzaxNLinCsaLMj3q1GiiZxv5O3U92bEOeCf5YsnJmMlEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rEraLIj+dXpw3yibwFm9cDPpkiLgs9JOo4Ps9pE1E2E=;
	b=tmsbb3OhtURc9TcOlV2iaQ247jd72eZ48f9TcecSoPz12pXOnmyPiLYSEu5X7hIEeRz2
	 AOJXWc/sWLhxFa8/mSCwbx3xIIIPgFSnGlvGF8elIsNepHsCAdSEXHRAMRoYg62W/QZhf
	 dRn/uWYDKFAKhL++LGDyYUXiYQwWC67OdhqWdhgysrOUJk8ZF4S7685CMZ2ERzl4smfL1
	 uxntP0OlRUU9NLZzOcJ6j/iD+NoEQ72Yg3v1YkTdeeYvykg32ss2Ci71v4rvsyU1NOfEr
	 zJ4h5r3Hjj4ecfpXGTMZPWRzrBPFYQKqrz6iNZzEdUQhFjmBm+/C0k/UhmYzgyc7DCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wv7qKQYw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A85606A33B;
	Wed, 16 Dec 2026 15:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wv7qKQYw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72F51F00936;
	Wed, 16 Dec 2026 15:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435432;
	bh=rEraLIj+dXpw3yibwFm9cDPpkiLgs9JOo4Ps9pE1E2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wv7qKQYw2y1kGN1V72O7/wsnbY2Ishe6gyu1FKBTpXf5oRMb1nUgiZ3l5C+6zXvOz
	 nDF6zbQiOtAAEcc9kM0W/Mf7Hg2Up0vUxPqMaxvXq4oW/gGmR08bKmiu+9D3iUzqo/
	 j04Uka4WAtcbnl0PrqHPuqzB07dDj/O3CIz6dx9g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>
Subject: [PATCH 7.3 0660/1124] drm/exynos: hdmi: put bridge reference on probe failure
Date: Wed, 16 Dec 2026 15:46:41 +0100
Message-ID: <20261216145359.206748417@linuxfoundation.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

commit 766c402ebe98abf355319ee2fbbaf205f8be5814 upstream.

hdmi_resources_init() ends with hdmi_bridge_init(), which takes a
reference on the next bridge with of_drm_find_and_get_bridge(). That
reference is only dropped in hdmi_remove(). When hdmi_probe() fails
after hdmi_resources_init(), including the -EPROBE_DEFER returns for
the DDC adapter, the PHY and the syscon lookups, the reference is
leaked, once per failed probe attempt.

The sashiko AI review bot pointed this out on dri-devel on 2026-07-16,
in its review of an unrelated exynos_hdmi patch.

Drop the reference at the end of the probe error path and route the two
early returns after hdmi_resources_init() through it. drm_bridge_put()
ignores NULL, which covers boards without a bridge on port 1.

Fixes: 2db0d298f22d ("drm/exynos: hdmi: convert to of_drm_find_and_get_bridge()")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260716132919.A3EA81F000E9@smtp.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/rc-b1-20261110-vc-19-b220c856ecbb@gmail.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -1998,12 +1998,12 @@ static int hdmi_probe(struct platform_de
 	hdata->regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(hdata->regs)) {
 		ret = PTR_ERR(hdata->regs);
-		return ret;
+		goto err_bridge;
 	}
 
 	ret = hdmi_get_ddc_adapter(hdata);
 	if (ret)
-		return ret;
+		goto err_bridge;
 
 	ret = hdmi_get_phy_io(hdata);
 	if (ret)
@@ -2080,6 +2080,8 @@ err_hdmiphy:
 		iounmap(hdata->regs_hdmiphy);
 err_ddc:
 	i2c_put_adapter(hdata->ddc_adpt);
+err_bridge:
+	drm_bridge_put(hdata->bridge);
 
 	return ret;
 }


