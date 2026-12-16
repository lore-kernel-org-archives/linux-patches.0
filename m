Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433774;
	b=ZL1tUFhFGL4sP87JXiMvVOdeEQ+d/cpq0VStisHoo4xxnYvbP5YMJB9bPH/eCcS1Aub5
	 WUDQhjmvTt7tIndBaYof6/VHugBTW6ez/flxOMI4AbH1fA+kNgft5+/Ckib5Kpkr0LM+d
	 4XeyVeNWgm2081DJ9kyHK8Fu0qSOHKbXq0CJPI1jfiXyMyG1oFsMtr+ytpvaFiw+VJSJE
	 BIPNebaA3D8k9gUT219LSNNf0jPdjxn9ito3PA9Rdh9xX3SgRHN/bdZKLY/dzs59aFwJc
	 r3l6bF7DApTKDyp4JUQ4vX7RWjsrDh2VsyIoRxYFLidxrT6tBaOQDsHu8kDTNUICm/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXC9NH/8l8Nhr9ZNlfjjvjfAQdQ0s9K1QzgxEs97PXQ=;
	b=cl/bYHZ1yMEeB820RZ9zDnBP40wmIp3PZWlyx12IfYncFWNpkInHjt0O6LommVFHkX9K
	 fgBxlwzEYVPvNdlhLG0dz2Tu2rz0a7FqT/CTfbExN64zGHuxZ3uuCbUSOL3ao4wu9fAy6
	 /LfBxhAfOwfqb7vX4ocVRCmQy7MsOWDcQiNgga6lcFJG5s7zOoOvxw7vjTgl82ZvbSETy
	 2qenJWNxcdAdPrTIbnoiuOr3/y2tPqY62KBLWryj42+296hGuR8ZsZLIN4QH3H3Kwx6Nu
	 zoPGz772r8ptShPHZv530RLcysi3qCzRKvMCUHTG5pIfzKCF61CKIPXiCoxkJj7DrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hsiQ8Wlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2685B606A320;
	Wed, 16 Dec 2026 15:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hsiQ8Wlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BA211F00936;
	Wed, 16 Dec 2026 15:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433774;
	bh=tXC9NH/8l8Nhr9ZNlfjjvjfAQdQ0s9K1QzgxEs97PXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hsiQ8WlxF6OuYAA189diKG0tXAERvKO7mls13Pbn3vnl12uLT8LGjEO7+/Qgm/Tie
	 ihaGuvVbd5+Rx17aSvDfEMyMaTKvPuAvCOYV0/BQAQk757UzvzLw3/6eEv4KcJ/kFh
	 mEfpGrLT3DEto1vdDrG9aYsxm7XSbmHyR7kAghFg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0287/1124] drm/vmwgfx: Never destroy STDU zeros Screen Target
Date: Wed, 16 Dec 2026 15:40:28 +0100
Message-ID: <20261216145349.633518649@linuxfoundation.org>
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
index 4139837f4cafb..5ad7e942ceb85 100644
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



