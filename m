Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380729;
	b=ZI3hHs3DW8gPI7e/zrGTP4Se947nAbNEF7iurtOpaqwwpobViJO8VV+aAfKP5PJSLV0/
	 qXRA6g3IbBffu7GA/60yYrz+4DeMVY7Pw0y8l8VjKEZElP5jtrCtFqbApJ/RX1gxC5I3G
	 UWujVqNOty2FLwEw1ZzpXURbTp83uCs8Mz/4zkX7puosuC6bmj4hAhpsM2MKZNbTlDY3Y
	 H7RS2b88N0WGTBeLleiYTBxZyG9f0cLeYbOs14DAUTxmDBO8yIoPKY9ZqZW6iq5/TAn7z
	 sE5c/kdHsSsakGIrjRcOL4+pS9HTg4csWVO3fuQLnZ/sUarrRvH8ZlNeFGgVhfFsI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0kS0ld0Vnq34ZfvzKjHt79e7a5q00aColvTl9B12MjE=;
	b=tKNpCdttzW8gLA4kR182CbXvF+XBQiuJBB8LT5Y1jxjK+5N3Hy06vI98Imopw9Rasayk
	 PkG01CW8PC1UYC1/6JVHKyJnteIqvmsok1aampvEF6vXOo184zmAfhEV9agqZVqdgOpJc
	 WSY1lVabUX14BTQy4KZBbpaQHMbCaTO4jjDYfGvdjoCJaKsXnHBjqH4GYkd8U0JysdEvS
	 jQd1OiYO1YfEr3+lek0nqK8iyUQzJiU/zspoQRxU4qe8m/arLVmHaUzmuCWzdYneaKErT
	 xUgmChqKdZINFGKRTJFF7N/TRQ7GMCxlBxDQgFOgmWHHlO3kvblmhaXHxYKBhr1vIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vy6mQtom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF46606A332;
	Fri,  4 Dec 2026 10:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vy6mQtom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175F91F000C2;
	Fri,  4 Dec 2026 10:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380729;
	bh=0kS0ld0Vnq34ZfvzKjHt79e7a5q00aColvTl9B12MjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vy6mQtom0lz5NbguXiDOqAYGp9b2qOVAdXjD9UuujuWpGoO0j8NP4odEbohVhekGS
	 48ppvxdOOYC4qmewGLhVw3k8Q5LWujithz7KcxnndJiMOeyxALCLX0WZw4sTxDupbX
	 1zKRHHixnaJr3nVDhLSD6haEmLDOXZIshfas3NlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>
Subject: [PATCH 7.3 359/742] drm/tilcdc: Fix suspend/resume drvdata
Date: Fri,  4 Dec 2026 19:03:43 +0900
Message-ID: <20261204100644.616986308@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Markus Schneider-Pargmann (TI) <msp@baylibre.com>

commit b4d01c788bfa50dc65ffb5fbc9db4135004c0e01 upstream.

drvdata contains a pointer to a struct tilcdc_drm_private and not a
pointer to a struct drm_device anymore.

Note that this breaks suspend/resume at the moment, it hangs on
acquiring a mutex.

Interpret drvdata correctly as struct tilcdc_drm_private as is done in
the rest of the driver.

Fixes: 3301302060da ("drm/tilcdc: Modernize driver initialization and cleanup paths")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20261103-v7-4-topic-am335lpm-tilcdc-v1-1-b7f91f9c9a05@baylibre.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/tilcdc/tilcdc_drv.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/tilcdc/tilcdc_drv.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
@@ -235,7 +235,8 @@ static const struct drm_driver tilcdc_dr
 
 static int tilcdc_pm_suspend(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 	int ret = 0;
 
 	ret = drm_mode_config_helper_suspend(ddev);
@@ -248,7 +249,8 @@ static int tilcdc_pm_suspend(struct devi
 
 static int tilcdc_pm_resume(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 
 	/* Select default pin state */
 	pinctrl_pm_select_default_state(dev);


