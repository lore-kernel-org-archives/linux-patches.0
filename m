Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435429;
	b=cC9vrqbnux30YD2HCR2ERI5sU16e9n/yJ3I2Z4kK7rOjcLE/ZmZ2Y3maroH4oKdv1rxd
	 NzeJ8G0twrl7usn79zDtBC8XyPbyeYv9VMnDQFWFh1Djsc6ntMULtTOPvKXu+RQ1hrmhO
	 KZ8vKSs/POxlpkQjuwVaYwnVd2b8DwvWK4W9XlL93Tqc+4LR2wvXGDXFTVa+DzdaThrx2
	 z5IoZ34AKZSFz2L4+hXO0ZsXifICeW3h1m8LRjoqvCtWoYzSGRg12a72CBIlH3tlP9LFn
	 BVrDELLlaia4U+5KlkrarnUZijzbC2FVwBsEnFFhcgI9OjF3QeaDavle8EvR7vDydeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cCWnF4ZwHwZZoRIbsnOFEpzu2X6+O27Iyh1Ta1jPOho=;
	b=dAxCG3daTIERUl3qzLsiNDd0xp5P1DD0SvjtcUPehUgMQbK50VrCyqZCYfcm49vli59n
	 BQ7BJBlhb2Y6lOEhMhD8AR8eRk9SRJeQrLsWTug9+g8IX0V6WfWl0EQY+c+lPPLFQMjfL
	 IFrWExny5y8EyC3kiOXwLgxhYiLUOnkxkQq7UgY2Maen+vj1v88o4juB1rcliOagnsNX8
	 tyQnPFbakUnVk8ci4JKqhckdpRVOtec8W1v4xxXh4wDuiKAoy7PMyQBJAYNaGypr5l5r6
	 IjeRqSwah1mtw0pS54k0qldg1+QmUB7WZ8HjS1tEwUbyIwydAx9fPXniVAAjazYDkzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UFg5XY3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821F1606A681;
	Wed, 16 Dec 2026 15:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UFg5XY3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D194E1F00936;
	Wed, 16 Dec 2026 15:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435429;
	bh=cCWnF4ZwHwZZoRIbsnOFEpzu2X6+O27Iyh1Ta1jPOho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UFg5XY3BIVN5/98Gw+g28Tw7FAEIEy+QDz2UkCHbZt0h3RuxP4XbLJqgWM/IyHexR
	 gaqR3l/jZL40w0/cqlgG9mWamF9bmj3Mn6UX2KCALT4Yes6hPryLFpaodPUBJxc42X
	 bK6fkPlhyvloBAqs+4/ZECji2JtF3SSYvhEAJCiM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jani Nikula <jani.nikula@intel.com>,
	Arun Iyengar <aiyengar1990@gmail.com>
Subject: [PATCH 7.3 0659/1124] drm/edid: Dont mark DisplayID Type VII YCbCr 4:2:0 timings preferred
Date: Wed, 16 Dec 2026 15:46:40 +0100
Message-ID: <20261216145359.179739730@linuxfoundation.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

commit 8de994c733c0674466056c8aa8530143ea0e5a96 upstream.

In a DisplayID Type VII timing data block of revision 2 or later, bit 7
of the timing options means YCbCr 4:2:0 support, not preferred timing.
Only treat it as preferred in Type I and older Type VII blocks.

Fixes: 80ecb5d7c0f2 ("drm/edid: Support type 7 timings")
Cc: stable@vger.kernel.org # v5.18+
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Link: https://patch.msgid.link/20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/drm_edid.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6909,7 +6909,7 @@ out:
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -6947,7 +6947,8 @@ static struct drm_display_mode *drm_mode
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -6971,7 +6972,8 @@ static int add_displayid_detailed_1_mode
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 


