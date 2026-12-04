Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386512;
	b=AL0qT1jqRL2Yjxvou+GNyQKCNcXLclS0qsj8iFO1A8QAo6sZw0HjzLCTA3VTYpyAfkT5
	 49QKCA6josbMVkRXRR5d92RV+xPS82ic6hwiOpzJPZtUPu0ZROxv8eSTT7UNJH64yGDz+
	 IGzUS+6p2TE8XWQgupH12577uB9OGj76o4igrxFTS0fZZ9xPrqORk9eWMuuPsedO1B9oh
	 u7YP+Sl0c5pM1ufpyXWrbJfXY2uRVptEOUJ4RUbTx0WF04czdwuDjTPqf2ftAvvyZr6l+
	 YbiTwAjVeBuqgC+SKef+4R2kEuxu/zoyYv0RPX+mIBlGXKkMtwBMaatveG9q+dRxTJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oTVc+KJPgvsJ8nRv2BAAnuLSTDKRvP0Jqy4TCO6ZBPM=;
	b=KjTGPVjBo5uXWk4gDOapwFwjdn/eS/dYNSx+i1OEyBfFzctYstU9c4SG9sZXmQ7tmLAD
	 CLUmMa6YP3PwcGdkU1FRu0HeByrFq1IZjL/qMaEQpMgir3fJP3eyiKBA1dcaoXND6hF1X
	 Ey0MYJSfOt9jrcpSFnq1538CvwBvR3T1TeQxz8KwQn2aQLMHiGRiO0C/lTNDnQiefA1X6
	 02r95tLnJFrHXjIchb5PpIRcXKmR37BSmc3xtHcciZ+LX4IPlycQsGkack419GOCv47S9
	 cqWLXrXB4kW2bm8MT8g665pzY0F9KHpLGfXgXdiI2FK5KdqtF9b1m8AaJRXiCX7wGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N1uI0OXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD3A606A32D;
	Fri,  4 Dec 2026 12:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N1uI0OXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12ACF1F000CE;
	Fri,  4 Dec 2026 12:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386512;
	bh=oTVc+KJPgvsJ8nRv2BAAnuLSTDKRvP0Jqy4TCO6ZBPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N1uI0OXgPkGg6oaEBPnqKnX8Rt5vt18UjLRVzPw8dyjJXNrKGuAlLkVJuk6/kXLaA
	 WZ6S7Lrzl31Vappm1Dak44qoVkufoFpFcB0Nmy0T1tG9jSZuzRZUn5jVmn/vWGocNG
	 snJR4ChKJeKUnh5CedLXwmtkVJ9SpZaXtiE3BDlg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.6 0995/1167] drm/vc4: Check for a validated shader before reading its thread mode
Date: Fri,  4 Dec 2026 19:07:02 +0900
Message-ID: <20261204100728.122051221@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

commit 15da41dff1f66a389d238db60a1c19fa83582d07 upstream.

validate_gl_shader_rec() reads the thread mode from the validated_shader
of the FS, VS and CS BOs before checking it for NULL. A shader record
pointing at a BO not created by DRM_IOCTL_VC4_CREATE_SHADER_BO has no
validated_shader, so userspace can trigger a NULL pointer dereference.

Check that every shader BO has a validated shader before using it.

Cc: stable@vger.kernel.org
Fixes: c778cc5df944 ("drm/vc4: Add fragment shader threading support")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261118-vc4-icache-workaround-v1-2-5b8adc2c84fe@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vc4/vc4_validate.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/drivers/gpu/drm/vc4/vc4_validate.c
+++ b/drivers/gpu/drm/vc4/vc4_validate.c
@@ -830,6 +830,9 @@ validate_gl_shader_rec(struct drm_device
 		bo[i] = to_drm_gem_dma_obj(exec->bo[src_handles[i]]);
 		if (!bo[i])
 			return -EINVAL;
+
+		if (!to_vc4_bo(&bo[i]->base)->validated_shader)
+			return -EINVAL;
 	}
 	for (i = shader_reloc_count; i < nr_relocs; i++) {
 		bo[i] = vc4_use_bo(exec, src_handles[i]);
@@ -850,7 +853,8 @@ validate_gl_shader_rec(struct drm_device
 	}
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		struct vc4_validated_shader_info *validated_shader;
+		struct vc4_validated_shader_info *validated_shader =
+			to_vc4_bo(&bo[i]->base)->validated_shader;
 		uint32_t o = shader_reloc_offsets[i];
 		uint32_t src_offset = *(uint32_t *)(pkt_u + o);
 		uint32_t *texture_handles_u;
@@ -865,10 +869,6 @@ validate_gl_shader_rec(struct drm_device
 			return -EINVAL;
 		}
 
-		validated_shader = to_vc4_bo(&bo[i]->base)->validated_shader;
-		if (!validated_shader)
-			return -EINVAL;
-
 		if (validated_shader->uniforms_src_size >
 		    exec->uniforms_size) {
 			DRM_DEBUG("Uniforms src buffer overflow\n");


