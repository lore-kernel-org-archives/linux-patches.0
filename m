Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913951;
	b=OrSrUWXBJGb1JKe7ovmBznxGyHr5JLkHnKq6YtsHNxfa0iy7uLpSxTzIAnsFxqMXSfHL
	 M4ZwUxSjBOAb+jrTuikGllkttdU3BXx3EyqL7oRBrpkhhAcjzRh8fXwNTxBkA3ccgvBaa
	 8wQut0KyDnI741N3nhz64bzGKAJsgHQvfvbJUjEnweoYNMAkTHws8v+4hg0XiYCYoMarv
	 990YwrJ27B2TCyG1MvX922agpZ+4oFxAWU4CwWlvjfyWeodCaKng0cj82XHD4va+CgCtr
	 6YM3pm1hfjkYe9a4jQEahWkpoATUTW/PlDZKqTJydGqFOwj+I0P2ngmzDYN1XT+2RLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pEk+KD4mXRR/fVZPnS2aueuMbTjTVwJahibenbkry2I=;
	b=YMjeNvADSdJryaV94sPTP3eJPH8473DptX+0yiSdj6prvFpm7YTN6YFZcnEViPgJjEa5
	 nPHkDpEkJl+btsjtrLLKQP4pfPMPRgg0PLHBUybn0ZOpzuJQjctvotHEOfHSV+dwcGBpD
	 FY0F3RfCOAaD54KBy7HRF21l7a6z2WN26XnsGVh2UHQS0yLksmjYZ0glQ6KmYEvXrcWDE
	 M6Ki9RGJi6btufJEw+0CRBaJvYSTENegDsCdHlUckM2ddXqlMR5c7J2tCpF7lYfz+6PDA
	 Eiv4iydF7atmkvDLvp/4W3ER+XdMmAwFFVk4cCL9SYztw0pstGoA6c/Vt7/+R50ZjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rH2fxXTE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B39606A31D;
	Thu, 10 Dec 2026 14:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rH2fxXTE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5291F0092B;
	Thu, 10 Dec 2026 14:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913951;
	bh=pEk+KD4mXRR/fVZPnS2aueuMbTjTVwJahibenbkry2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rH2fxXTE6CB/AMhyc7di3X4zHR+zQrUgNV5cF8N3eItZJxEK4JK6XHHTSiVEgmc79
	 UIBfvKGqn692u5P9RBLh1c7O3uzkR+umI1+p9pp4lu0CJg8tJrsCINitsGgxjldjle
	 YkjDF12h9CeROYdkqhnG2cdx30XRB3lUvVdEh3eA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>,
	fausten <yunfeng.li.nb@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 093/592] drm/vmwgfx: reserve cursor MOBs before unpinning them
Date: Thu, 10 Dec 2026 14:32:44 +0100
Message-ID: <20261210134034.758495834@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Zack Rusin <zack.rusin@broadcom.com>

[ Upstream commit 8a9b3b4c3a6cc95ea959183e20871d2421a6b986 ]

vmw_cursor_mob_destroy() unpins cursor MOBs when discarding an image from
the plane's cache or destroying the cursor plane. It calls ttm_bo_unpin()
without reserving the BO, although TTM requires its reservation to be held
when changing pin counts and LRU membership.

KMS clients issuing repeated nonblocking cursor updates can exhaust the
cache and reach this path. On a lockdep-enabled kernel this triggers
reservation assertions in ttm_bo_unpin() and ttm_resource_unevictable().

Reserve the MOB around ttm_bo_unpin(), then release the reservation before
dropping the BO reference.

Fixes: 485d98d472d5 ("drm/vmwgfx: Add support for CursorMob and CursorBypass 4")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Tested-by: fausten <yunfeng.li.nb@gmail.com>
Link: https://patch.msgid.link/20261027211729.646988-7-zack.rusin@broadcom.com
[ sashal: Replaced the file and function names with vmw_du_destroy_cursor_mob() in vmwgfx_kms.c, since the cursor code isn't split into vmwgfx_cursor_plane.c here; the reserve/unreserve change itself is identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
index 03bf0f9574bcf..5b7f04c3a3772 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -236,10 +236,17 @@ static bool vmw_du_cursor_plane_has_changed(struct vmw_plane_state *old_vps,
 
 static void vmw_du_destroy_cursor_mob(struct vmw_bo **vbo)
 {
+	int ret;
+
 	if (!(*vbo))
 		return;
 
+	ret = ttm_bo_reserve(&(*vbo)->tbo, false, false, NULL);
+	if (WARN_ON_ONCE(ret))
+		return;
+
 	ttm_bo_unpin(&(*vbo)->tbo);
+	ttm_bo_unreserve(&(*vbo)->tbo);
 	vmw_bo_unreference(vbo);
 }
 
-- 
2.53.0



