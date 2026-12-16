Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441105;
	b=UxgCGfhvJes3s4DDMa2MVDeI8XRssTtv6ixf7XuxGcAwYnAsinfH+zThBUxu4rFbSmXx
	 LWKZJgeLx4f0owJFxnzY3WH7GLBoIBtWjLFBwZNMNrp8Rw9ThPAFa2COb4Ff7St/YYq+F
	 8rv4ika5fxYRcWHCiqBki36RoY38glZm88q7D2HwSs5S1Gra8uY7VgyrHsMwkJ8kjN49M
	 Bg/wmRRAeCbjKLtT5+QuVXWC/IeypAHEZ3nsmWA+yT2uJD0hVGbXPnQdcyy/uEQa/rsvR
	 mCCSZrVKm4KQa52TXep7eVTbLtUsNrIbqKBHQ4+jUTixQWfinmLJ2OufQEsFfA5nIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6U6T7CDiyo9qFbYelwaIfcvLFAZB4wYpO33vdrn2yMA=;
	b=HrzmH3WjD2oEzXFUNIyWT6w6ePQCP09SLUGDzX3ild8dBIWUZqfuwZFloT3tavuQlOCg
	 M15hsfliF2c8Uav3hrYq9p7L7//c23l7DM6evouEaepNew8q8Lu2MwkY9BkONLCqLeSly
	 aPUNepvPGJ8Q3h+HMNoG4fwVqRehiLrcsIH7xE7eFJk+vkQU+4Bfl5f7nDXMJzAGdg/r9
	 qil46l8YrR997Y3b30midzFoUveYTGn6XxUlfTP8oyOU6OazTYJlH3HTmoBUEan82D6Wb
	 iyXGoTDCC8/wa/2OysyvdFlH7mOqJ6kA/9J3aUdJ341dOIT8TzQXES2MbCtgF+eeKeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0JANLcCJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53668606A31D;
	Wed, 16 Dec 2026 17:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0JANLcCJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EDF1F00936;
	Wed, 16 Dec 2026 17:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441104;
	bh=6U6T7CDiyo9qFbYelwaIfcvLFAZB4wYpO33vdrn2yMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0JANLcCJxfkf2Z5Onuxm0ddl+EFSdhalCA5lDH6f/R5SdNljuEvyAlyGAYz6NGZXJ
	 lEekwBef5oGT7/KgkwCWp2ml44J4TCLDHdMVJe+flnz4zW0ULpiTMz9oyuVMfYbRQg
	 lQacyBN+PC9rZNXeYQP8uOqaA9VJYjwTfdeyRviY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 267/747] drm/vmwgfx: Never destroy STDU zeros Screen Target
Date: Wed, 16 Dec 2026 15:45:37 +0100
Message-ID: <20261216145313.087007449@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 82d18b88f4a7e..3ce67d51566f8 100644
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



