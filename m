Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915584;
	b=SMs/JVTeYGbLyeWqlCyIg3/N0nyc8pS1t78J0b5cj3oE5W+lZzCqYUryfrmLpfuZ/a5X
	 +Mkfds6UdI9zQgCk/Mkmtg44gg7F0dO7XY1qZGzNjtSGEpoe9yZNzStPWSznxx4gaystY
	 FTTUFfdG95iR4eXvn39zhmq7/ZpFzI/oHAac7dEDFz+PhsEG4cdvFNirUcniHENgTEYPr
	 5K7hzhe0IlwMMs5jA9to5ocdukb8gPfSBoOh2H7s0z5h97R7vHnV29bYk+YMvAzZsY3ul
	 g8ZroBB7dLEIpxuNP+o9oVp22uBCfvwCSdxY6VJ7AIe+lzU7q9ROHSp/f+okkJ/0Agg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z9DwUmnXfEnJQVixlCLqwHJS7uMoXIj8hV741dQDZCI=;
	b=Z6vdz9Sx+PK8Ps/XowAUW3Z5y4fGkiKgQHpXnvSyROogck6T2+t3LmmKhuWwWk/7/gGJ
	 ynnyG9qbNZDKOR1iDMb/fUhjf+zmYU1HU6xI8A+Hpy2Gb/pSUMvcSMz6qArd1aT7qXFK1
	 5P41dCeIA0Jr4T0/zF3KEuwfNTKfNPnIhxNjMiOzW439wWqDyKVhDj55TitbLH87Q2WsB
	 PbY+W+5NTOkUR6t+1U24QOZxVRMUG6cV4s1VUcMXMe3lPO6RVNrkuj15eeUSuYAwiXrHh
	 gx56EB/1mN7mP/rtxqxGPICXb67SGCoDEPwIvohkdbZo8dpMDBQOcPcF8OzO7zfFk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wo7DxMJY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098B2606A31D;
	Thu, 10 Dec 2026 15:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wo7DxMJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5656B1F0092B;
	Thu, 10 Dec 2026 15:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915583;
	bh=z9DwUmnXfEnJQVixlCLqwHJS7uMoXIj8hV741dQDZCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wo7DxMJYYgEINKnqUd+LhAgbR9nPnlYtBj4nMN8AjlOgF5z0N69AHXxHA7BFuVpip
	 yQ2H9/Y/FaCYrZYPtmdIWQdtG+AIF/ALDvDUem9x7AYjopJZKnGjCb6p19CHTetPso
	 J7cO1ykNJrI3+j8JnaggX+sFg7fXgMLw926E7K40=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>,
	fausten <yunfeng.li.nb@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 085/502] drm/vmwgfx: reserve cursor MOBs before unpinning them
Date: Thu, 10 Dec 2026 14:33:53 +0100
Message-ID: <20261210134025.447897378@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: adapted to the older function name vmw_du_destroy_cursor_mob() in vmwgfx_kms.c, since the cursor plane code is not yet split into vmwgfx_cursor_plane.c ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
index 79e9f9e4828fc..e24c47882fdc0 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -224,10 +224,17 @@ static bool vmw_du_cursor_plane_has_changed(struct vmw_plane_state *old_vps,
 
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



