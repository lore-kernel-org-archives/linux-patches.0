Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438347;
	b=nbRS4WEq4P2rDaIsUZHCRj1P2aIXVLNgdU7fDa1/64YCDLvno6JVAWPhyMU8BwRgzCEz
	 Zhf4hnTCF9VY2xJg8r+2Fw8J+oxuCZlQCbTPs2LEeKGPZczvzpKAtYPJHUtqUAKomuP5F
	 o4kdC+sHw6xLQ0CumEvTb/asRDwhmwXhSHxfALWuJCtcA718yo1pGDKB3j+1szbJTxP67
	 eSNBwg/7qqX0S+KF5WTiOh2IKL19/knBs12pfTVUjauWenAuBZHTOJHk07TmT5BBMKh2n
	 3rILpSFuFPCi+APNhttGHWjfzNm0Y6k4sqc5IIKJhZcRsvHjXyeltWAsI/h4lmpkJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kgvWSPP4+lR5GkJyF7yo2TB6/Cb5CsSfX+vP9mlPWIQ=;
	b=KrbtPa6C1md4+kf+8qyPbXy3ugBJKIQyID5MbTAbKsWL6M4JtboNu7qHvr43tFfYDY/Y
	 laeeYaISwEZzmjOYiqatrpWxT8ckiGhSgs751u4J5Z/NT7V5FOfnKrniGKmoTzT7PrLKi
	 SSg4OT/icMGkMLptMat2Bx5ozUvX7D4UrLXqammWPAyP+eMd+Pc377ZrecTmHimj/2v8m
	 QWq44AWqSJdkCrvpTkhTHk3pkTZpZHppb8ozCHJaC0Byp6YFVqtYTiS5SosdYIa/1QDz1
	 97CRc5+/N7tDa7t1TwIKMGCccgfGMub8F+14N6ivb0psdhivkH/IY+bb9iuGDisxR5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c7xiVqpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46377606A320;
	Wed, 16 Dec 2026 16:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c7xiVqpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6E91F00936;
	Wed, 16 Dec 2026 16:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438346;
	bh=kgvWSPP4+lR5GkJyF7yo2TB6/Cb5CsSfX+vP9mlPWIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c7xiVqpwdFPMDCd+SWP0HvuFP6OjcgYcRc5ePiiAy8tzSCZuvGHkFQ9pQArfawNoM
	 j6M6TcvUJHuu9W60rTVH5bNNeoPmb+9VOD4gjEGHRLwjgj5KFlNZ1FeGmaL/+xK0xd
	 RYO9m84OR7Zyl+0i/TVDkC0yiO2kQqOZ3LSHc/6Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 272/986] drm/vmwgfx: Never destroy STDU zeros Screen Target
Date: Wed, 16 Dec 2026 15:42:11 +0100
Message-ID: <20261216145335.883062683@linuxfoundation.org>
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

From: Ian Forbes <ian.forbes@broadcom.com>

[ Upstream commit d3cbc7400e075eb8b50845fe0bb9fa2ad560df60 ]

When some VMware clients connect to a VM they query the existing screen
target information to create a window of the same size. If the VM
display is asleep and the CRTC is disabled we don't have a screen target
and the client will not create a window which may lead it to have no
way of accepting user input.

Without input the VM cannot be awoken and the user is left with a blank
screen. This can be overcome by using the 'Send Key' command from the
client's application menu but this is not an ideal experience for users.

This can be fixed by always leaving display unit zero with a screen target.

Fixes: 7ef91dcba172 ("drm/vmwgfx: Don't destroy Screen Target when CRTC is enabled but inactive")
Signed-off-by: Ian Forbes <ian.forbes@broadcom.com>
Reviewed-by: Zack Rusin <zack.rusin@broadcom.com>
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patch.msgid.link/20260514153103.1465013-1-ian.forbes@broadcom.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c b/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
index 20aab725e53a8..8dd73d405026c 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
@@ -448,6 +448,13 @@ static void vmw_stdu_crtc_atomic_disable(struct drm_crtc *crtc,
 		    !new_crtc_state->mode_changed)
 			return;
 
+		/* Never destroy DU 0's ST so that the VM client always has a
+		 * window to accept input from. Otherwise we may never receive
+		 * input to wake the VM when the CRTC is disabled during idle.
+		 */
+		if (stdu->base.unit == 0)
+			return;
+
 		ret = vmw_stdu_destroy_st(dev_priv, stdu);
 		if (ret)
 			DRM_ERROR("Failed to destroy Screen Target\n");
-- 
2.53.0



