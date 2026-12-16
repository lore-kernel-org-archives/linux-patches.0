Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439054;
	b=rbm7LdCpqCfk1QkTQxl2vqHWsi00KN4z4yx1MG3sAeGFrBmKEpinnGLfJP8aDm7sDoB3
	 6fjUvvCyEmkM1/+C318X6Q2jxA3uWJH6RSxBBtbPd0Zxk9ON7od3mYUI0lfGb6gGDFpnM
	 Pj0WzY/mO4SiT10XD6srFzdKLc1UXzszfK/YdIpRfgIFbHT+R5XUu/sIXvMiydqQWM6Oi
	 s2DdHOkTd5YkikDrUSKszLWERhRWdcQhTfLDFj8rtgjkZjTFDnY9KFGFFOxFkOp9ODFuy
	 Pg+OxS5cH7NpuXNsono6J+LVOQflUKFvvJGHVm6AckcVLQm59mrYf30QjrN/vzQIK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zC7OKA9GFKFtk3ezdc55a5PySOybiJScj+HsMhLwDJw=;
	b=imFhPQVX6HB2S46+VOnQ6fSmX8wmzZyri5+1yBs2l10rShOJzJTP8j6NU5nTkcqK/+T+
	 2sb/bOtZCKlPp3QB2vrjeM6FwD2IVbyOK8Q5FGJQ/FQLyq8xGjaetu/Hyxp+XSczD1mjn
	 58n4NTYL4Mhe8p2702WuL3U02mCrK/QM2ChYJBlO4+XAFuaXEU4klkuV0m065I6bd0FZ2
	 VaDOUY90EkEg8wZUmW68BcPKXKRgFDmoyiJVVsaxTdTh7Stc/HxBdFIf/fPxoRBqvJ9As
	 tWVaFt9P6VfnxjuYJhLNDOzmghQTojIjZOBXl4MpFkSxHg1sPbmgFrWGrkhwWY3aYEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1pL1iUxg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13F6606A326;
	Wed, 16 Dec 2026 16:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1pL1iUxg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5129A1F00936;
	Wed, 16 Dec 2026 16:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439053;
	bh=zC7OKA9GFKFtk3ezdc55a5PySOybiJScj+HsMhLwDJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1pL1iUxgFI/FsUVIhgET8ck3o8PeErhjGGGx8mLfV4csm2jYLHgO8Y9C97McBBbIs
	 UxFJtxia1yCc2JdAVEUeWuGNve+ooakE9rChP00kewt3hGgIRBn8/jLc6S1Vul/+rp
	 OTSI91oGecYOZ3riyeovag1BQbjBF4SPCm6RRmaQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jani Nikula <jani.nikula@intel.com>,
	Arun Iyengar <aiyengar1990@gmail.com>
Subject: [PATCH 6.18 562/986] drm/edid: Dont mark DisplayID Type VII YCbCr 4:2:0 timings preferred
Date: Wed, 16 Dec 2026 15:47:01 +0100
Message-ID: <20261216145342.392928445@linuxfoundation.org>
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
@@ -6784,7 +6784,7 @@ out:
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -6822,7 +6822,8 @@ static struct drm_display_mode *drm_mode
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -6846,7 +6847,8 @@ static int add_displayid_detailed_1_mode
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 


