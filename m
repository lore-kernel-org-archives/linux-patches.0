Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436274;
	b=w1sqmFNJmzjVYt+Qo53A2uvxjRS0jXkrxwtCh3zK0k+DOpW/qwWro9i0RLkAECMHHKcn
	 Qljw6L9U0Pwmpc3uQVEvE+u0zbiQXhp+Z1eI3/kvKeR/L3pX2YAIEaRvI+3U2+SE2j9N1
	 fotr+XrKXE5gopXaFa3eWuanTGHO6nFeBY/I6vr4UnC35MxDpo34TvpCpKFGJygSKwDGf
	 HBK+6LJLNfvtMfb0OaqETKTJNHfbiAyUvk3jADtOtcybRzX5DcPouW8cJ8NsXa1/MQGYl
	 R1i2f1b+yTN56LpxuTLyi89YnkwXbaFIFMuInK+04c/zqYZIiv/xXoQOJl/5ZD4IUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C6Hxhaa31m5Lg8GQ9/AVSAog/yNsm5d1kwsiv7m9tec=;
	b=3gbGx0rFVgoYVQtJCMoAqJfdJQaf4wvoLOvfqsqo5wDMymZB4FfWiqZmAkj3IOcA2V6C
	 HLfMDM1m66fU30Dn1YHLoBvKITeCQSnNQ6lI6m4yVwZm2BOcSb+iPzDyOr0p3fEqkPfge
	 fjgVDpxMDy6wBdnhj5FhqCvk51tG+775ApPqprkcCa+dLXWePWSEzq9u71MuplEmwTcBe
	 yF+WokKFoyh8ccOYn0dhl+kRS1DPwMWCJj1LwqwskuKLkcuFJheT0PYiVArkCFBBJRkHq
	 7lWKpoAvz3V4gRN2oU+9cWxW8/AZmDByPgsflnuxpG/P0neMjgYZ7PGsHooqACIrMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsibbX0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9B3606A321;
	Wed, 16 Dec 2026 15:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsibbX0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CCD1F00936;
	Wed, 16 Dec 2026 15:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436273;
	bh=C6Hxhaa31m5Lg8GQ9/AVSAog/yNsm5d1kwsiv7m9tec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DsibbX0M3wHuBJMw0cYTcgVk3d1AAaVgZ4uty9BYMUh8dGGVmEJ2T5+UxeQvSFvnU
	 6u4QEVIvepxBUx5iZpL71bD0Azpt7HxV7CXFI2oxj09WgP0VgJL8INYVP3YRjAmeKj
	 QaDMm/7aRgOGPVWxMHfBRy6zH/FqP3fVM47nHJWg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0998/1124] pmdomain: imx: gpcv2: Take a reference to each PGC node
Date: Wed, 16 Dec 2026 15:52:19 +0100
Message-ID: <20261216145407.782408762@linuxfoundation.org>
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

commit 42b59cfdc681c5a55a974809c61f00ac708d36e1 upstream.

The child-node iterator owns the reference to each PGC node, but
imx_gpcv2_probe() assigns the node to a newly allocated platform device
without taking another reference. If platform_device_add() fails,
platform_device_put() releases the node through platform_device_release(),
and the iterator then drops the same reference again.

Use platform_device_set_of_node() to give the child device its own node
reference, paired with the put in platform_device_release().

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260530004541.E04701F00898@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/imx/gpcv2.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1523,7 +1523,7 @@ static int imx_gpcv2_probe(struct platfo
 		domain->genpd.power_off = imx_pgc_power_down;
 
 		pd_pdev->dev.parent = dev;
-		device_set_node(&pd_pdev->dev, of_fwnode_handle(np));
+		platform_device_set_of_node(pd_pdev, np);
 
 		ret = platform_device_add(pd_pdev);
 		if (ret) {


