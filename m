Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912550;
	b=naG2GdngS72xEd5tJtigdWaKvMVFcukGi3buQa6O8oANAtyZA8m5RviZJyE6eb9RcV2N
	 4xf//nzJ/4kAcrgn6lpqIQ6RR72iWr3huIqWreG9nlJ1P9GAfpvXVvNlNKncpUksSCRps
	 nvtsCdKL1NkZrPAkOSrmwXUZdYurw170ciKY/XZpGVshfvhrCHt76NW2uFfpQXQ2CqL6N
	 U7yYXboaLNBcukbOp0A1v40bAKWnVNEyvktcgrXeoPfjIkIe/HopbTPH3wmKvb2f1GlMK
	 5FQUKgX5FlFqLEEOHVDnF47Ptsc1m+/S86Z0G1q5SW6zuj4/ITlR+scZgvq3QHDWPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cMavdsBW6SVshCS5ke/eoE9KCzA2At/4X/JnqvqWb2Y=;
	b=ai4qNMiTTZl+AA/KEZHwi812LmoaDiNMGtl50bwPbVnwb+wscgaHCPMy/VcchojlvWBG
	 /vGVL9uoU6iEWUxOv4s3BzvaMVDfS9w7NdqceNkqSSc+YEB6hiRST1kUXbdiRh5jR3aSD
	 7UecndUQtBn/E93gCPfcfKu90CERvyeY4obidy+MDaM4S6OHDjfyMHs82sm92i7iieemS
	 sXmnG2qzNBSy6XvvptOxx/FogK/dU+DD4rIwwYcDGa9RYLgGODWt96gGqj3HJ4Y+8fa5I
	 eXbWssUFMZ5JWnZx0Mkf6OkrgnJAJxVqbTGpN3tzZwmPwTesbMKp+Uzz+FAFuz3vJYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NuE2Zehx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B12B606A31A;
	Thu, 10 Dec 2026 14:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NuE2Zehx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B571F0092B;
	Thu, 10 Dec 2026 14:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912550;
	bh=cMavdsBW6SVshCS5ke/eoE9KCzA2At/4X/JnqvqWb2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NuE2Zehx5dzISLKZ7xr0aLmNY9nnGjPSpRbmLLW/7KSHU5ci8BKTw8432TavljUOG
	 emoW+YSlfSeis7GW5QmzCYN1ah4pC9v9WaTd42o/1SrKrOSCgWfuHwodoy4RWPv9CI
	 +K7sOYDtAGEbXP1Yk5LZyQO6dEwDl24EIm5ZywGg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 346/588] libfs: end offset readdir at positions past DIR_OFFSET_EOD
Date: Thu, 10 Dec 2026 14:36:58 +0100
Message-ID: <20261210134040.875617699@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 45eb9737058fa78a73f17a5da55c8cb482c6d5bb ]

offset_dir_llseek() takes any position up to LONG_MAX but
offset_readdir() only skips the walk for DIR_OFFSET_EOD itself. For a
position past it mas_find_rev() starts the walk at the highest offset
in the directory. So an lseek() past the end makes the next
getdents64() return the whole directory again.

Before commit b9b588f22a0c ("libfs: Use d_children list to iterate
simple_offset directories") the walk went up from the position and
found nothing past the end, and dcache_readdir() returns nothing there
either. So only walk for positions below DIR_OFFSET_EOD.

Fixes: b9b588f22a0c ("libfs: Use d_children list to iterate simple_offset directories")
Link: https://patch.msgid.link/20261101-work-libfs-offset_readdir-v2-3-c621125b56d1@kernel.org
Reviewed-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/libfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/libfs.c b/fs/libfs.c
index bed6a6eaf19a0..7d9aad3124710 100644
--- a/fs/libfs.c
+++ b/fs/libfs.c
@@ -531,7 +531,7 @@ static int offset_readdir(struct file *file, struct dir_context *ctx)
 
 	if (!dir_emit_dots(file, ctx))
 		return 0;
-	if (ctx->pos != DIR_OFFSET_EOD)
+	if (ctx->pos < DIR_OFFSET_EOD)
 		offset_iterate_dir(file, ctx);
 	return 0;
 }
-- 
2.53.0



