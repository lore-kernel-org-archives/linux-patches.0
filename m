Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869277;
	b=TIaMVaZU7Cblc2hPjHrfSfseygp+m3QzcL5mqpD4C/xqlwwkN3Hk45D2r198DICMDu4J
	 0MaowKUaCA0IwUQ/B9a+5ZM0+Xlno96Xj050uVrB4SbmdQZoGUA4Ztzx0AXZO8LzYs6yS
	 WVHRVRHtz2t+tpRbPRXNpaKULwmqU/uiW5pZJTY+w67ZSfqs8ue0ABniTEBYUGYiax67b
	 /Y8ZBNy7MPoeJTdnxQDkWep6Q62i9Or5zhyro4tn7YG1Gd6hKR8HzOvg/jru7AMESqDRY
	 BbiQiNDkOZghIbdxSo8PtjFjPWlaxV2u3ZIHqtWVKkpwYh8ihZZ832FCTFdSBS1xQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U6N4Of0B4tctCQs1+W2LykxnbFlgnzls/452VoMwwgE=;
	b=zQOhPYagJlKxZHqi4hVzZRO9LOfx88vUYjn8GT9XNBfGrFDyPo+0vBgu5uSC0PH49SVH
	 jQXG1G/Ts5Ghcasf1LDnRR567MAzZwV/pxME94zDe0feh9ijNF4ixZ07bK00v5HqZ94Zl
	 +2eLXs6BLFTdTcJG1QXlO2OJ//AqVHqr8meEgP6ozYuud+us8NDL7fBowiHCu+1ohdc1I
	 bcwL2jR+AGchI48xCGegVu+XZk5ZmjW4ypJGef73PlcMgrEJcEKi3w8X2QfS3y8odYIwE
	 JImjryAt4b26kCKGribUh87STWWAQQghuy/fnTVOGesp8qNoYy3kyRCkj+k0siqDn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ErtXY36Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEBD606A31A;
	Mon, 21 Dec 2026 16:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ErtXY36Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2931F000D9;
	Mon, 21 Dec 2026 16:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869277;
	bh=U6N4Of0B4tctCQs1+W2LykxnbFlgnzls/452VoMwwgE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ErtXY36YEhg28aauk+2PNokUJxlgqyt/NGpWYZM8i8NgaOIFUDspnBNxBlHY9kkcb
	 TT0qYaAG4qCjQbrHHd7h2UhjCmZ8G8yuZKLDFGWKvQhpPWlaTSjaCUkuMsnNpK3aUL
	 FJgtRyq3fWXB3Ayb9lHluqP3b1t/OI8lJxXbEwGA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Oarora Etimis <oaroraetimis@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 333/359] drm/vkms: widen the packed pixel offset to size_t
Date: Mon, 21 Dec 2026 16:53:53 +0100
Message-ID: <20261221155113.761747938@linuxfoundation.org>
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

From: Oarora Etimis <oaroraetimis@gmail.com>

[ Upstream commit d5e920f93daaafb80aa52a2b915e7c722705de71 ]

block_y * block_pitch can exceed INT_MAX and make the offset negative,
which reads in front of the buffer. Use size_t for the block pitch and
the offset.

Fixes: d6dc39e49567 ("drm/vkms: Update pixels accessor to support packed and multi-plane formats.")
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Link: https://patch.msgid.link/20261207090522.12675-1-oaroraetimis@gmail.com
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vkms/vkms_formats.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 4d5fcaeb82c58..26061db5319c8 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -32,7 +32,7 @@
  * With this function, the caller just have to extract the correct pixel from the block.
  */
 static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x, int y,
-				 int plane_index, int *offset, int *rem_x, int *rem_y)
+				 int plane_index, size_t *offset, int *rem_x, int *rem_y)
 {
 	struct drm_framebuffer *fb = frame_info->fb;
 	const struct drm_format_info *format = frame_info->fb->format;
@@ -45,8 +45,8 @@ static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x
 
 	int block_x = x / drm_format_info_block_width(format, plane_index);
 	int block_y = y / drm_format_info_block_height(format, plane_index);
-	int block_pitch = fb->pitches[plane_index] * drm_format_info_block_height(format,
-										  plane_index);
+	size_t block_pitch = (size_t)fb->pitches[plane_index] *
+			     drm_format_info_block_height(format, plane_index);
 	*rem_x = x % drm_format_info_block_width(format, plane_index);
 	*rem_y = y % drm_format_info_block_height(format, plane_index);
 	*offset = fb->offsets[plane_index] +
@@ -75,7 +75,7 @@ static void packed_pixels_addr(const struct vkms_frame_info *frame_info,
 			       int x, int y, int plane_index, u8 **addr, int *rem_x,
 			       int *rem_y)
 {
-	int offset;
+	size_t offset;
 
 	packed_pixels_offset(frame_info, x, y, plane_index, &offset, rem_x, rem_y);
 	*addr = (u8 *)frame_info->map[0].vaddr + offset;
@@ -128,7 +128,8 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
 static void packed_pixels_addr_1x1(const struct vkms_frame_info *frame_info,
 				   int x, int y, int plane_index, u8 **addr)
 {
-	int offset, rem_x, rem_y;
+	size_t offset;
+	int rem_x, rem_y;
 
 	WARN_ONCE(drm_format_info_block_width(frame_info->fb->format,
 					      plane_index) != 1,
-- 
2.53.0



