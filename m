Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389204;
	b=yQzlNxq7giNylViLiy0csXKtu94Cydx0VSvMsyy+t9kCaiYC7MbzxcyYM6A00QhUFddm
	 wYxl9e7VFP3Yh83rZnspagYinYLbAaWBoNtYWkL/1jKx9G2In5Zc9xyk5INlpmdQUGPYI
	 V7JAZiEMx8UOheJ5VPuTlHtd79KJUckF0H49pOrFKpiBpY7VkTBzdBY+QPC9CuWj9BeNH
	 1ThQzYmyrme8SvaWhn0EMvViaJry+w8lt8db7AlBhxO5kk8C92EOEXPViMIZy6LTZAlvM
	 fENIua1Yrg4qhP44zmthvcUOFoI5/G7f1ktzBxtCuEC7gOhRDAUH/IAU40th7vdO45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ISpcXCYKHE58LNrXeIbVLMfrKEqf2Yh32ZN5Wb+xcgY=;
	b=tCXdFgQUWkBk9UgyRF+/I1T8/YyZXK/STtcnAQPbyOvcSYs7ZG7f6mw8Hp3o+v6qMIud
	 uJiw7gpUHvtZ7gBIe1KwAfdiFK08biGQgxtMQo2qexXgfmS7845J0GIAm5cr2NfI1WRUj
	 888+ti54OoHVJK24RAl/1nQcGAIzKXkHYqdLG3rR0BbL74OJVzXh2b+vuti7V0q0sILZe
	 FF/aoyB+3Pa4QNJh22X4wiHbjDrpC4HcB9cwTc14unnECxcOPnS5DX+JFshlrclWPeyfK
	 icv77LCy/ptz3D1yx1r7XNmj/NnxE8Q8FHPNDUAhpaXRLfz9j1hwcjkYw0nekDYQspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MW9neHJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E539606A330;
	Fri,  4 Dec 2026 13:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MW9neHJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73DA01F000CE;
	Fri,  4 Dec 2026 13:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389203;
	bh=ISpcXCYKHE58LNrXeIbVLMfrKEqf2Yh32ZN5Wb+xcgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MW9neHJZQBHv21umfGFZeOZrO1IJ2AHHoGL+HB0PH4CuUz5unz/47pUvEWy3V52Jf
	 eRktmNMOiioPnf0peIyBWJdSqUkNaVI94/Ns50kvb4HtXsCF6feyDZIyYeOArZBsDq
	 0EkW18W+s/k0p1ijC0JjErjlsjXwQC+JWa+a+Yq4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.1 0904/1059] drm/vc4: Check for a validated shader before reading its thread mode
Date: Fri,  4 Dec 2026 19:07:15 +0900
Message-ID: <20261204100707.433773613@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
 		bo[i] = exec->bo[src_handles[i]];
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


