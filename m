Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380830;
	b=aMlWBCVAwcS3XulbxES0JsuB6HxPQtKPgeABI4PQ3ZzuiQ4kSm+3q2bKsQAh1gu7zOX7
	 kehBJQXqU0US6ER+J8GIVjc4weUTktBF/9cbdAsLllLd3DmUx4pTNv+uxvh8Eki9FAaRW
	 R70euAutAK3UZL4Rlc0m77QypJH5vtwNAvWA/04VGoJB+4D8fPZlEtzAA6cdR0toOi7r1
	 laJI3A94b+Qo1GbQ1a5qavVnWDUebcPkd30fALociACoky4PDwYYU3yMIMsWFADQ2gTjw
	 AtLUZwaR3nLWIkNUDtdCOko6VUlajBRSj5DBMdNTSdKdtBtQc+jiK8xUWAy+PGGYMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UgoNGTGqbQRJUoB3ZAoxTKd9HlgkeBc1IENJsq43rpo=;
	b=C3+rNJ7QonCNV0ELFAQHv2uxkdmjVKDFb/gM+2g5qHjr6fJhNzQBSmwC0LsYFFpPebO1
	 ++eifZv1z7QT9Dd+XhniPsxpCJ/Uxndam01nCOD9scr1yno6K9DTxmrOAxPnX1HYh9GSC
	 Ut0XLd8aPNIdL/5OBBfRrkZtS3LKEVtSfcOT235jhS3BkNnsAAUJhs1qIZG0Jok9aZ2jJ
	 kwL3S9GosWXcXzzGWJs9NYrFr84+K0uPXdcdt2TeH+B8VhZbp2LnAhSGV1FEs6OnLTwsF
	 rb1QgZXgYMzN5IBqsl3IDXTyd3jUfR25A8GBoV68/cvsjoWuqJmldn5F2OsSubtI5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hgvzIk5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CC1606A683;
	Fri,  4 Dec 2026 10:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hgvzIk5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E48C51F00897;
	Fri,  4 Dec 2026 10:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380830;
	bh=UgoNGTGqbQRJUoB3ZAoxTKd9HlgkeBc1IENJsq43rpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hgvzIk5h9Q+HqREkUI5rYEVCVe7YQEDudBhOLnVowbh8b0+OKjxdpizszlScS0J9E
	 Q0E+OiLIfVopjSA73DCFLLSEi0mb6txnIjSfzsdPIRULD+6qbZawjNKJXkzrMEipxk
	 L9em75w/cwiTOslpXZT0seuIr+p2zDshguqy7YU8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 7.3 401/742] drm/vc4: Check for a validated shader before reading its thread mode
Date: Fri,  4 Dec 2026 19:04:25 +0900
Message-ID: <20261204100645.748707426@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -823,6 +823,9 @@ validate_gl_shader_rec(struct drm_device
 		bo[i] = to_drm_gem_dma_obj(exec->bo[src_handles[i]]);
 		if (!bo[i])
 			return -EINVAL;
+
+		if (!to_vc4_bo(&bo[i]->base)->validated_shader)
+			return -EINVAL;
 	}
 	for (i = shader_reloc_count; i < nr_relocs; i++) {
 		bo[i] = vc4_use_bo(exec, src_handles[i]);
@@ -843,7 +846,8 @@ validate_gl_shader_rec(struct drm_device
 	}
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		struct vc4_validated_shader_info *validated_shader;
+		struct vc4_validated_shader_info *validated_shader =
+			to_vc4_bo(&bo[i]->base)->validated_shader;
 		uint32_t o = shader_reloc_offsets[i];
 		uint32_t src_offset = *(uint32_t *)(pkt_u + o);
 		uint32_t *texture_handles_u;
@@ -858,10 +862,6 @@ validate_gl_shader_rec(struct drm_device
 			return -EINVAL;
 		}
 
-		validated_shader = to_vc4_bo(&bo[i]->base)->validated_shader;
-		if (!validated_shader)
-			return -EINVAL;
-
 		if (validated_shader->uniforms_src_size >
 		    exec->uniforms_size) {
 			DRM_DEBUG("Uniforms src buffer overflow\n");


