Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870040;
	b=y4fyZUQlt42BYOG+Ol5QIjRwTT5Z8VIsqnX/AEVbZkT5M7omUftjpkzweMnKSYQX4ixH
	 2710hqJqPqnnA7iytUt1E01zFML69N9CvK+t1XsJy3AiWBFf67mXJAnHOPO6erIVg6z+g
	 vnwShzn9TeAlLOEfDwBNzjUTV/3mNkjsXVWNNWQVWSFD9WL4pBLlWHDumd6xUVeCj0uuG
	 TM79e6RBo3HxqddtQyd0gQ3KUBrPXG2BgOtmK0OczW+gssIo604/p2udM/kCuRN7qjJT7
	 UNPaNH2HdHyCUhaJZEhXI8JNCH5fJnw5xW8TYstsq33y5vIC2PRAwr15mIoeg+YEabg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U7a6rDzkdim3GhkSKbgZPFYW3tdNWOPg9yWjn3MQkp4=;
	b=vLf4CtDCC12VfmxRiUd+po7RvIB93zjZV5izDu/OiAWVuhKsBB3lHsS+Poe4qqI+EKDX
	 u8Jp5yXuJ9px+xLfvV+NcVC/8wkmU1Rt7NG+YYGazkYi216rZad66kqJiSTOAuAAG1DCn
	 urwmCnPyfr2lGLjO68vyhQg3En06CSfQZAOPTNQOPo40M1XeIrPDceAN/qz3oUS9yW22E
	 zORXV4MqkTlyfxSxdyglFdDfLh+v8aBQ0yugzEOMLPPYnxqAjJy+UJNjEY9MEFDRupvC8
	 l7RtILKoiShutB7CwCEdNF8hDWtMboK1UiPQg6IuXaBmNels2V6h6p+zp3dxPakqMlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eYhY6BRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22F6606A31A;
	Mon, 21 Dec 2026 16:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eYhY6BRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501051F000DE;
	Mon, 21 Dec 2026 16:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870039;
	bh=U7a6rDzkdim3GhkSKbgZPFYW3tdNWOPg9yWjn3MQkp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYhY6BRpd/IDVObRLe0i946j1YzTxtcINnx3nN7/EbGuRYdz6OxBSpokii+lyi0t7
	 gIN8/3Na87kmlE4uNhTxSUw1bbieMCNNZ1VWLfz5Gbe7wWb7vyRSJU2oGCg3wTYJfI
	 JM9SxQ1iCtomzm/wgo/otP1ql68+Pf/2HlC3OT+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 270/336] drm/exynos: reject zero-sized plane destination
Date: Mon, 21 Dec 2026 16:53:31 +0100
Message-ID: <20261221155109.655154299@linuxfoundation.org>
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

From: Shirong Zhao <shxzhaosr@163.com>

[ Upstream commit bc3a28cc7f94739e1f53ff245a8a0b3a5cfaa509 ]

exynos_plane_mode_set() computes the scaling ratio as

	exynos_state->h_ratio = (src_w << 16) / crtc_w;
	exynos_state->v_ratio = (src_h << 16) / crtc_h;

crtc_w/crtc_h are taken directly from the userspace atomic plane state.
drm_atomic_plane_check() only bounds them from above (against INT_MAX),
never rejects zero, so a DRM atomic commit with CRTC_W or CRTC_H set to 0
reaches this division and raises a divide error.  The check runs before
exynos_drm_plane_check_size() as well.

Reject a zero destination size in exynos_plane_atomic_check().

Fixes: 3cabaf7ea704 ("drm/exynos: add ratio calculation")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/exynos/exynos_drm_plane.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/exynos/exynos_drm_plane.c
index 7c3aa77186d34..b03761279ee8a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
@@ -241,6 +241,13 @@ static int exynos_plane_atomic_check(struct drm_plane *plane,
 	if (!new_plane_state->crtc || !new_plane_state->fb)
 		return 0;
 
+	/*
+	 * A zero destination width/height divides by zero in
+	 * exynos_plane_mode_set(); the DRM core only bounds these from above.
+	 */
+	if (!new_plane_state->crtc_w || !new_plane_state->crtc_h)
+		return -EINVAL;
+
 	/* translate state into exynos_state */
 	exynos_plane_mode_set(exynos_state);
 
-- 
2.53.0



