Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912120;
	b=3rfbdXvTM6PooBEbTMV9ZuRs1uZly1OT+Wq1aGYQ0Kq5fEhQEMTrOsvhLjL2hEoszPjP
	 1RAltWB9bu4dAaWq/aamPSQ69Qmr6xpwKwH0nBGwvFhhEuiU10rEvQkXfJljFNyPi6Wj0
	 /FiuJZpnbcH8oK9LoPwvRsvcPzClWiqUMrhpod02Z7ddKEjNAuaqL6q0xtvlf7FT7eHwL
	 8Ven0MzAQTDpirj3VpQyLgx/sQv9XkWX3++SrLhADXBZ0Ay4GGIldjcbFf8TlE5CDCCiK
	 4ZxOhgzxMG2cc/bICadA7SrlEVsbJP8NfnSfjs+GxyECJ2j914DMK06vF3mXH1ezLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xwv9RgmI9TQet9PLRBn4oZLq+UvTVmJ4cjVr95IG/N4=;
	b=4Kd7GqCD7qjqwsf19q1rH/rmGgvw/1XTjIuaW21oj1/X435AJHirXHuYfMzOSGpC1Wc2
	 3fBS9BvFYJE2fbdi7jIc0XqZ89zdXvP0mKJJElzceWqdb7yxFxpEKwq7dSZ+6hYzS6bBi
	 PR2cLpaxOysARKsMXwKeyCIb7+vCcOl2n7Gd1DxTqd9TtY5FlTWZrSO8gVlsuXFDWFtQo
	 GFyiIiYywvaD51DicblSpJN3XQz/N4JZz/jv7IP0hdDSgh9n5GyWo8pcNId8WvxIcyXlQ
	 /3Yc0jb0S/3tazBDuMSI7HfXa9bhLxiqbUPaFvHacl0PtD1kXSJoEsN9qSVQ0NXtmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZwIRBrdf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4BD606A32F;
	Thu, 10 Dec 2026 14:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZwIRBrdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3110E1F0092B;
	Thu, 10 Dec 2026 14:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912119;
	bh=Xwv9RgmI9TQet9PLRBn4oZLq+UvTVmJ4cjVr95IG/N4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwIRBrdf6NGsjJkj3Q5Xw8kiEfNrvaJ8ug3Xn4DtgnyU9XXL/WiegjJYmAyoKfCT+
	 a5zZU6lf3XeC8VuFx1REGzrpFlxTX+oVoAQNbgx+l3/UmNSbCvaW0WXaAf8px+JKRB
	 TFnqIUoVpCNgF2Wi9o7ywXTtFVi40R3XNpqighy0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Sandeen <sandeen@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 184/588] xfs: pass proper leaf argument from xfs_rtrefcountbt_broot_realloc()
Date: Thu, 10 Dec 2026 14:34:16 +0100
Message-ID: <20261210134036.852300684@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Eric Sandeen <sandeen@redhat.com>

[ Upstream commit ba7d05f4078051e9b68a08c213eefae0edbc8a0a ]

xfs_rtrefcountbt_maxrecs() takes a third boolean "leaf" argument, but
the caller in xfs_rtrefcountbt_broot_realloc() passes level directly,
rather than "level == 0" as is done correctly in
xfs_rtrefcountbt_get_minrecs and xfs_rtrefcountbt_get_maxrecs.

Fix that.

Fixes: f0415af60f48 ("xfs: wire up a new metafile type for the realtime refcount")
Signed-off-by: Eric Sandeen <sandeen@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/xfs/libxfs/xfs_rtrefcount_btree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_rtrefcount_btree.c b/fs/xfs/libxfs/xfs_rtrefcount_btree.c
index 72d778acd79d5..838150cf1648e 100644
--- a/fs/xfs/libxfs/xfs_rtrefcount_btree.c
+++ b/fs/xfs/libxfs/xfs_rtrefcount_btree.c
@@ -332,7 +332,8 @@ xfs_rtrefcountbt_broot_realloc(
 		 * realloc it and possibly move the node block pointers because
 		 * those are not butted up against the btree block header.
 		 */
-		old_numrecs = xfs_rtrefcountbt_maxrecs(mp, old_size, level);
+		old_numrecs = xfs_rtrefcountbt_maxrecs(mp, old_size,
+					level == 0);
 		broot = xfs_broot_realloc(ifp, new_size);
 		if (level > 0)
 			xfs_rtrefcountbt_move_ptrs(mp, broot, old_size,
-- 
2.53.0



