Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383887;
	b=l8XF3OWMHFfZmi5SZAaoNinBukV4Iw2I7vIR5ksn1Bz09Ve740xnFk2xuug/7Pp3n7ip
	 olRsHmEQkqtOXyyemagWzRSkb1xDEtS75x8l0dpW4cYSoYo9S2hYV7n4WIYuWXgjneYPk
	 Sf6KeEMTAjGu/pNI+HojYMSYUyXB24EQOkCG+9sahbmRbAjLag0iuaoGWB7vuYZEl793S
	 s73ejMibsaZAc4zx73aOxK0LXUgIxKIzvg9ziwBlBTq1Rb10GD35KySDBWFobGo5RbAtj
	 H3uMfK3APFkdpKmQmN3OYjn/r8a2BT+mVJYHVv9AKWZuAbbjXS+XdqOYERxGwUr/WsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4RWx8KdNoFXUdID4T8ZfvVUjhBmx5zWQCohOMB9cdNg=;
	b=j4yBGXEiqe+VvXASVlz23T4WEgtLSIqbkLue9t/JV5toGa2EJuysPqjYjEWKVjUmDtRi
	 f0GpcIgDyPJEobgfW52yoHeu/P6+F34Xo5Op3yPficqL6j+mxLxkuhVRaW+7cxGaerAf2
	 eTbzB7g67+R0s3B9VaH7CtvsZ/4u17ySYgFN92d3965wx9V29ULUlYWvzNCfYCBTkWPcM
	 nYpyY+zDC0W7PENMO9WmykQW1w3inKScCfkl4mAimBHO4izFCNZtHhpasd91KEIfNKseW
	 UHMsnA2bP3QrHAyX6oaG5lCQ2diy5SGToJvP4Ri9vblnIA/9+ZhvKTXR0i9sSpIeyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MZOrWVmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C4B606A32C;
	Fri,  4 Dec 2026 11:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MZOrWVmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A731F00937;
	Fri,  4 Dec 2026 11:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383886;
	bh=4RWx8KdNoFXUdID4T8ZfvVUjhBmx5zWQCohOMB9cdNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MZOrWVmDjqBWEYpZrkn/OgEp3zohDKl+56gx/OC/yXajtfZ2lnlGk2ceM12f2Ha5E
	 WvhWF3N0G1oe35I2JgSM1LS9D/82RAp9KeV0QzVouhu7u3bj1WTsD3zx9Z3uxneXx+
	 Zkao/lZvOX7K+tIi3EWvGNnIBITCMcI6sevszqoo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Steffen A. Mork" <linux-dev@morknet.de>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 373/555] fbdev: fm2fb: Fix iomem access
Date: Fri,  4 Dec 2026 19:06:56 +0900
Message-ID: <20261204100624.116535550@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Steffen A. Mork <linux-dev@morknet.de>

commit 7d4a8a804cd1a3bcaa1a9a38e87517ead3130ca1 upstream.

This driver has not been tested for at least twenty years. In the meantime,
the frame buffer API has been updated. This patch addresses this issue and
makes the driver functional again.

Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/fm2fb.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/video/fbdev/fm2fb.c
+++ b/drivers/video/fbdev/fm2fb.c
@@ -257,7 +257,7 @@ static int fm2fb_probe(struct zorro_dev
 	strcpy(fb_fix.id, is_fm ? "FrameMaster II" : "Rainbow II");
 
 	/* make EBU color bars on display */
-	ptr = (unsigned long *)fb_fix.smem_start;
+	ptr = (unsigned long *)info->screen_base;
 	for (y = 0; y < 576; y++) {
 		for (x = 0; x < 96; x++) *ptr++ = 0xffffff;/* white */
 		for (x = 0; x < 96; x++) *ptr++ = 0xffff00;/* yellow */


