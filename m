Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380770;
	b=pkWgfChTlqLHhjHpHwQOf+61xkDHkT3PmGg6mR0KSEM974nOi846uJ7HxfxMSQAS6N+K
	 Y7goBi2XsBGeRni2SNPl6+Kzfaze3GwdVP2VyQIdPJ/csZhzPm/O5/bmudfGmpOT3qfL0
	 AaZcrVjm9lClGa3FVKibx2xgs7VODBf0mOABFrr4OvuLCsfjnBj4gXGiG6kpvATMoo3xP
	 YJoOjKVitUWsU7jh6Pa1dB+sS6jZ18gIEFuPXcopSmbTtL0ZZFu15J/6Dd8lzTRwrGLda
	 l1E3f27+LsOnVmVx6gBzvmwu5fwZ7Kq02mVttylI39G1NKwE01KkB3PZsnuVqGewmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3RrQNOspLz6FHESJC9mXgVD0Rki8/VO2Z5JoXGndbNw=;
	b=W+Lp6KHQshr84Zivh+Ek1ncebrr2zhG+L936EEWrrAUB3EkyF+KwxMc9Cn+MBLLNPKZf
	 qNLcSmDmh5yVsZy6e26N19hw5YyUVCYX5vpZHRqrXCKYV9KCcOwFAQUvWLIVoFoYETET2
	 A1gE325VuCoQwAi/aD0WYYpJMYuWLYtsA5OGuXe8dHejiw/v9qX0rQq4TgFLCsRdno+P0
	 x8GmzgUzMs08FXUIpS5FkIMD1yWiqHx+7f7DRVJ53zhTrkR9mt/42wXTrOpZLDjvGmy5s
	 r3umoQuV19PSMsnz10HLXJAOkZlTsgLGs3lai+aQhzglEZhn9ITbWplDSE3KAXoK1rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zavNBGoE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07F6606A322;
	Fri,  4 Dec 2026 10:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zavNBGoE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC491F000C2;
	Fri,  4 Dec 2026 10:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380769;
	bh=3RrQNOspLz6FHESJC9mXgVD0Rki8/VO2Z5JoXGndbNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zavNBGoEA9F1ocDUG58i04lkNz7BcJ7/ysbQ2c8lZr2PwVMPDqggdz2zEll6NIaiA
	 cUvKir1yprCard+iCn96ODGMqV8BAYLb+3wD+FjPXP/SnjspKzEZeQznbd2GL4nE96
	 d2P8I//7PK6O0YdfFijmnwnDq65mzpaSKNrjnuus=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>,
	fausten <yunfeng.li.nb@gmail.com>
Subject: [PATCH 7.3 417/742] drm/vmwgfx: reserve cursor MOBs before unpinning them
Date: Fri,  4 Dec 2026 19:04:41 +0900
Message-ID: <20261204100646.179631868@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
 


