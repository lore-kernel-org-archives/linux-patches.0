Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917083;
	b=qEJ3YLKHghRCNW8ffGXn15KqW3wil/fO2pposTwXcWD+F9wJ1TomhaYNvpzcc+VOFxue
	 70XVVwsiGe6n8FmOpNqejsMGpNwYcfGx2UUur9rtxXT6LqcEJ27+weGzPWkZNF0VxXCHQ
	 g3k0fGhoe7rw9TiERehV025nGv7SX1hjWGSbxHuMdFsRKhansoT4U2NEKAXl58L3ww2dl
	 5XIjiGJJtMbNkRpN6QOlvhVITAEdRTRwTnJs49o0gIFybz9kif+dUfedhSajdJ8MLS5xe
	 yWX1lHUYPmLxlt+0zfnhXBtCmMsN+rkTDPsSJ6qtyjSA4zJfVx08CVUL76NrEh0sj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4/1GlhNsV3BAwFG3YdqPD0/ULpIAfe/tEpuh+nP+EPo=;
	b=V4Ts/oWUXuDkB7EI/VQ3SpTkISWYa/ZLiaQL0D2wPFwHq6EtsIyWMSGG6H1HmT/l86YN
	 n5mwBpJr3//hGxX+GgdA1JgkQL+OK1F/KYyX6jWnmj+gCUZCq2vgB67OKtJ8sNm9+bowi
	 F/dkgYKH3OSBlCSzqfr069dS/nma3fAHibtoDtNJDQIMZQpFlRaCp+gXvtLW8Iwz0f+JH
	 eCXGAl+mHzmYBJ3qdu9nW01Uw1smfy3LkukK1T1ZzS5a8X6sIK/mbmZXqpTswyzqod3iQ
	 BFfGjRHKpbVVYANvVH7jh5OKZ6yrkvGJD/kKgfxVsGi0n+oGe4cIP/ywytdpAuEqpow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMuBmwYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CC3606A31D;
	Thu, 10 Dec 2026 15:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMuBmwYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766A61F00A04;
	Thu, 10 Dec 2026 15:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917083;
	bh=4/1GlhNsV3BAwFG3YdqPD0/ULpIAfe/tEpuh+nP+EPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sMuBmwYY91ZBu4Sg0HUYlW/09XocOXYlJxCCyiKpL0k2CWJG74DcakyWTJtHDvYPg
	 vJjWSByceG3QluR+lajAZ5iQi3408RvCrPikq5mivlkiQKhApLgFp8qkFxkPFKHIG8
	 iA8Itjs6ynt4evcJSzM14rq5la77v4AV7rG5T6Ds=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>,
	fausten <yunfeng.li.nb@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 066/443] drm/vmwgfx: reserve cursor MOBs before unpinning them
Date: Thu, 10 Dec 2026 14:34:29 +0100
Message-ID: <20261210134021.670561563@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the fix into the older cursor MOB teardown function (plain TTM buffer objects), and dropped the explicit kfree() after ttm_bo_put() since the destructor already frees the buffer. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
index 739e5e5ed8129..28f8dc30159c7 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -148,12 +148,17 @@ static void vmw_cursor_update_mob(struct vmw_private *dev_priv,
 void vmw_du_destroy_cursor_mob_array(struct vmw_cursor_plane *vcp)
 {
 	size_t i;
+	int ret;
 
 	for (i = 0; i < ARRAY_SIZE(vcp->cursor_mob); i++) {
 		if (vcp->cursor_mob[i] != NULL) {
+			ret = ttm_bo_reserve(vcp->cursor_mob[i], false, false, NULL);
+			if (WARN_ON_ONCE(ret))
+				continue;
+
 			ttm_bo_unpin(vcp->cursor_mob[i]);
+			ttm_bo_unreserve(vcp->cursor_mob[i]);
 			ttm_bo_put(vcp->cursor_mob[i]);
-			kfree(vcp->cursor_mob[i]);
 			vcp->cursor_mob[i] = NULL;
 		}
 	}
-- 
2.53.0



