Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386517;
	b=rlOykClPu7WvZrJDSrC96JcPzfx9j11otn65Ypy+w495Dh6ftm/ijTvof4Ycj5lCWkRN
	 Z4aBKybjfDUA8+fJccPcGbqFJnIhQyHjNpf3WAK8cWcIMX9L5dJd8cyZQ4LYc7h23BgrP
	 dLcnntvM47XmAyWEYbf9PbqcsT6OBVJVHuZM5BXym67EcvIuyghpxp8b9ue+CSqHRvqGy
	 muptcLxHZA/bbrMvVNxM9CFwkQh4eq0JKIh6vjXdjJ/AkTwOhuod337O0LNjiVPLvu4Mu
	 R2tXIKRZ1UTDaVY969WW6x9Ek+OtXKUpGFMJBNF0KIP5hs9hJN9ZScpbUNGHYUV//Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RrMh+T1+pAqqH/H6oVsD76rBcRToDj5RBYSprohcWWs=;
	b=Fwrc4VeivC2AK0Zt5I8iMZQoxxQ39gr75kvCy7VDKj4HMQozbAKBbxSpsUb0VnP1HugN
	 JiW0sj/6J36XgGhGTI8pdfwhHuTVkPAQ8fPEIXNCwDXAEtu4xmTvYyCEAld/EF6T0U7ZX
	 nTvYfEjj0EsuNpFIb1gSk2Yk6jirdw57c/KdTPzP4F8LAOdkg/tm54ZfI8ml0YUf27XrW
	 jDZussJ7+avvJn1bt+sIgaub3nH/QXhJrsLLb/uYZ9C9hkB2gNcrCfBvZoZUVwwg6n/+R
	 8zydWht7fgnCmirHf2xkd8f65EenrqLM0NJ++6AADauxULMJxqjif+JJROy8tzmz1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1An4OTD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC15606A336;
	Fri,  4 Dec 2026 12:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1An4OTD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90DB1F000C2;
	Fri,  4 Dec 2026 12:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386517;
	bh=RrMh+T1+pAqqH/H6oVsD76rBcRToDj5RBYSprohcWWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1An4OTD1bQ42YEkkffD1cMVJDfAg4HP35/RmF/nj1K2FgDYms+ocMDcqS5UAsBqa3
	 kQoj73T4VQjCjKVZDj77CkaHzer3XexqoTPAGzJdUDlBC2RqsNqkrttC+a2KXtBA42
	 E/3hL1BIsr1pIrdHzdgCO2p7ujBTbY88rByC6+eA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.6 0997/1167] drm/vc4: Fix off-by-one in the shader record BO handle check
Date: Fri,  4 Dec 2026 19:07:04 +0900
Message-ID: <20261204100728.178125090@linuxfoundation.org>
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
@@ -822,7 +822,7 @@ validate_gl_shader_rec(struct drm_device
 	exec->shader_rec_size -= packet_size;
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		if (src_handles[i] > exec->bo_count) {
+		if (src_handles[i] >= exec->bo_count) {
 			DRM_DEBUG("Shader handle %d too big\n", src_handles[i]);
 			return -EINVAL;
 		}


