Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382274;
	b=ozeIEn7+bXk7Mpj4Byt4rIJM3pjv4X2FJngaBUHBcQM+XU3iW9u9Ji4McjvXez9uC+OD
	 ymWGSDwasIW5UZvwGsoq/d2NpUxDUz6fxE3lLwdWh4JBMJp/QZiaEbIGgi13vpjDrsYur
	 rpdS//u7MBHmcIfHdupYHFz6Te+eDZwFBA6csD5Ak8VUqhc6wA0L9IgNkc7FnZdKXxisu
	 pkY3SShk8CpiRwZVmTtL91dwlJP5ouTFA8rEbNR6sOo85dIpgKqqWp95zH02iCHBssXSJ
	 H08BW1aFac3zHbRPKVwfb1yW6g70ipSH3qylWFimJx1htlXGdhqkGcQ/r8os8dX6GXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fLJB7q03UhGiRptglaKlPj2iVNzr3z/UAiCFviVKVoc=;
	b=0Hrs/cak2rlzTBSDUeIZLv8sQUUVHBvfauod46SVRK38F6isxVZ79pA3TuZ9Yar3ltA+
	 bXg4h/K7poc4f9gkiDltKX9L0BedloMzWMk34FTJIxc5Q3LLPeAn+/lwmQkD3Exwmjezr
	 eeHRqrixSf4v/3OswBgofnZ1zQ3rPS8qeUgK8GUjbngQX8lkWR8O5Yp2oU5ox6r8qN9w2
	 tGFA0J98DCANl1RMpeZ6BL/fxcKxfBWuOLRSFeVgs4w/2NdaUEGayicw20JqenI2XoNzt
	 3EYMlkMYVyaqt9PesnnUYWcYqowQUlPFFOPsl177xv/eaBl9Kx4W1IJ9Oc6J1YkIFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Neapv5b6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3BF606A32D;
	Fri,  4 Dec 2026 11:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Neapv5b6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5C61F000C2;
	Fri,  4 Dec 2026 11:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382273;
	bh=fLJB7q03UhGiRptglaKlPj2iVNzr3z/UAiCFviVKVoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Neapv5b68ExAkGS+R9IiNBj7Q4OOZOyuK6BJs6ijHFQo1/hxepUJKhUA0gn576DoP
	 Tw17/o6nnF7tXY7/Madr/2bBR9E826GjVLrm3ouHWMA/FnB1o0cUC8Xh299sL6S8qJ
	 sW1T4JfP/6XczkJ2iPMqf+yfBVC/2HMfnmEYogtw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>,
	fausten <yunfeng.li.nb@gmail.com>
Subject: [PATCH 6.18 383/703] drm/vmwgfx: reserve cursor MOBs before unpinning them
Date: Fri,  4 Dec 2026 19:04:42 +0900
Message-ID: <20261204100638.031410246@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zack Rusin <zack.rusin@broadcom.com>

commit 8a9b3b4c3a6cc95ea959183e20871d2421a6b986 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c
@@ -150,10 +150,17 @@ static u32 vmw_cursor_mob_size(enum vmw_
 
 static void vmw_cursor_mob_destroy(struct vmw_bo **vbo)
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
 


