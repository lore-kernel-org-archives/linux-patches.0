Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870065;
	b=xjfLactfi0ZSoMQ9nmU71mBEQWfdi+Tq21C1FGpssgfLkBtUovKMOjcoHSBHETmcqsdm
	 CnWwc1adrAZd4AkdfppE3AZixUXZjaG+b7Hh/dBZeVl50V/cYG88nc0cCCei0k/d+ZJTk
	 I/Y0vfwHGN7Jr6U9+a1bZ5BdYEjdY6oNN9kwmcbS6+Pv6o46vVyFEy4doYNlHND7jqSVS
	 EhEVej0du0VpQS6vrrbS6hoEjzFUsY1dj3+GOcY7sPgu2X99jwVsCLYX+UA6+WMr7weng
	 c/XXPr9aTGophzVDy0sZ7wVRiwPGQLqLBz372xsPvWrFbpuBSb4NNNR/tNII10U3PDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=igjEemtCvYtsN8ySdYTkMLSv0JCZAT/BfEE96P05BNg=;
	b=z3krj1c9zUo/3aThQZ3R9I+N3kDQ1Pg/clRb9+7RJl7VLj58ruo4W+TkriLZ/MoPIYs2
	 DfNKFXhib/VJN9/y+5mnkohG5Y3/TBz8GL/yOXuRj3lljNDN1az0qO+DiRL4GCKgxNGud
	 6zMUm6Y2pu9BKKEtWSGQN6BqITd/BDutZp4alfcN2a84HinPSpOY9TtcCrX62+Ixjuii1
	 HzmDgfu/3dURzDZFpHoQA0hI0MDIYPPAR990Bu1OLfwuk2eo2CdDJI1FDJZW4hxezCqX5
	 NZ0EmXqboj0umiZIfdr+xvv/FRJL87TyBant7/5hQkWGSZrEPc3qfqnLyiJ0aM2RLUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E3B3H3CI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099F8606A31A;
	Mon, 21 Dec 2026 16:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E3B3H3CI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661C21F000DE;
	Mon, 21 Dec 2026 16:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870064;
	bh=igjEemtCvYtsN8ySdYTkMLSv0JCZAT/BfEE96P05BNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E3B3H3CId3W9oMcozYLs+0dmv4ANvLjI+zseDz7ZdToiNrGKKHZ36mc9vv/Von4gW
	 qvIDkm6qN3tNVrdDx/tn6TVMhBXupkdsJlSRQleVP2O8Pp+KlluZjhfC16pOIJZpDq
	 jIG0eMpttPh5ZUHmHGRF4QICsjnL3yb6PDzULnE0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Oarora Etimis <oaroraetimis@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 288/336] drm/vkms: widen the packed pixel offset to size_t
Date: Mon, 21 Dec 2026 16:53:49 +0100
Message-ID: <20261221155110.071623280@linuxfoundation.org>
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



