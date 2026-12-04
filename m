Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382244;
	b=xK8/0sZOGKeE6o+U3PIdRkSgR8levPAfEQTgkACSNl25E4W+F0molwkbEaejwUFapdBN
	 qXAuC4UoLEbaPK5hlpP5Fu55o2BarHawT4/hpptv6wO48UqJv8SYHYYfTUIzX/a7q3ase
	 GB271mt89JnLGc0T3LxaU4IL8oBqPZr0E+4y/WeDWbr0Uep8EWJ6KJQnDp3O7LjyB2HgL
	 0Up7uRbzMjlWvCZXm4VqhcM6WpF7NQ4GKM1errStDOF7JTWiTRxcwd2S7mAllADGshMOj
	 Pe1MdM2itN0D1BMC5Q+H5kJZUAiTfINmRi1FtbKaJ2NgMvXZA/MShWvvD5s6Ah5Ef6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1BTTl3f4qIFqotrO9ua6uVWHkJ2uxmQV0lOY3TYHUOo=;
	b=ReTEb8PvwtB6DMQG5EyrmxdsgiS5wgbmAcZYRH/ohFXpXYnuV7Nak7+q8ii6NHxNYusQ
	 eW7x3tGtPxAMS8ae3VhJsF1rBcfGlBDszEDxDGUZdO+LbcuBeyYEcmMqG9ih3vnPtw6lg
	 oPDa8sWQIhomRWySQFTsQaGTz9ZFYNX2WyPWeAH13dxwp/tpDADJJRPHRr2ziQSdiXg2f
	 WunfWtBnF3A4fArQrlMEx2jKJ5E2y6INmspPBmP4itsPIl3F8jMWQiQA+RO06IFmKqCrl
	 eTcaEq1/IYDhxIm224R3TW1ud9MUgFzfYdhFBVM+Kvs+DiS8wHREj3+V14iGz3sxsUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oCeOeCqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C66606A322;
	Fri,  4 Dec 2026 11:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oCeOeCqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A25F1F000C2;
	Fri,  4 Dec 2026 11:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382243;
	bh=1BTTl3f4qIFqotrO9ua6uVWHkJ2uxmQV0lOY3TYHUOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oCeOeCqCdRZNPr4cpHjr2Dwo5Z1Py3r+NyWttJbgCkXT7KDmey6ofHghRVbkWHFdY
	 o6Pvqqe88kJFBizmkQ5B9j8khXtWdCltcaVFJVAWDbUeHIyk7jYwhdEBUFP+nRR11G
	 L1HSrCwk36XM4EVWIZdSFq870shIQ+liW26HvNYs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.18 371/703] drm/vc4: Fix off-by-one in the shader record BO handle check
Date: Fri,  4 Dec 2026 19:04:30 +0900
Message-ID: <20261204100637.675185917@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

commit 1fbbd14add401c70c178f0fa13016a3a53ef0de5 upstream.

validate_gl_shader_rec() accepts a shader BO handle equal to
exec->bo_count, reading one entry past the end of exec->bo[] and
using it as a GEM object.

Reject handles that aren't below exec->bo_count.

Cc: stable@vger.kernel.org
Fixes: d5b1a78a772f ("drm/vc4: Add support for drawing 3D frames.")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261118-vc4-icache-workaround-v1-1-5b8adc2c84fe@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vc4/vc4_validate.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/vc4/vc4_validate.c
+++ b/drivers/gpu/drm/vc4/vc4_validate.c
@@ -814,7 +814,7 @@ validate_gl_shader_rec(struct drm_device
 	exec->shader_rec_size -= packet_size;
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		if (src_handles[i] > exec->bo_count) {
+		if (src_handles[i] >= exec->bo_count) {
 			DRM_DEBUG("Shader handle %d too big\n", src_handles[i]);
 			return -EINVAL;
 		}


