Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914702;
	b=p4bo6hErqIAmXwCLDq4nLLz6Y3xnWfW/G3OowAwI+3XU6pQvFKh0aUW0myjYYB+ByEuc
	 x2RcBpYCNcHT4jVgAORYjDty3GDVsYKh6kgFOQqZQru02x+lFjwL9+sFsN+PiBJP1THIu
	 HhmOwYfLpjcAq6zfxuV6cR/dudInzFuVjhmOzdnCxzOr7mEYDs/CXoLVz9dK7PhuoXodr
	 yTP4w6IyNyZLE5X2dSe2TFtKg2oqEviUUSapUZ01/XtgrgFUOp/hBCD6z0+7iJ16PYjJ+
	 rm30sS/8/ugUFFl1RoOTSwnGgQ7p40BMD+jNuqxGri+uAMLoGxE2DSzYKt2kGpKfahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sq24X+yA9baleicXNGzLu60PLi0n1aIq8r1omJE+L0g=;
	b=U+YJRF96AvrF9V4xTmuFQCF6q9TkX3anfZ70DE4SAD2xaMNR4oYOJKkTAw5+Gin33dA9
	 Q6wpUcc+r/akJXAIl+KSHMi5EsQgatMChzyZJGzrHfLWMJSGpSUg4Kv/fiqkJFla1DHCV
	 HqsztbORREqFdyQH8ekIi+O3BtUIn6wXYeCBNfoSXNAPo2wPwZyiU+a/hEu+3dTQeCDq8
	 uq39GIoYt77QgM2VyA3ZxdW4qLFD88UI2RF1NxPGzs3tIjSbtU5TUmOe5itnInokCWTdO
	 sgZHS3mSlb1TJA9PCndcLFOScfJL4pR2DgG2YhlVwTLU/wYxEFJacqxiK3/wlbEDNtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QTz98s6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB4D606A31D;
	Thu, 10 Dec 2026 14:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QTz98s6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE351F00A04;
	Thu, 10 Dec 2026 14:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914702;
	bh=sq24X+yA9baleicXNGzLu60PLi0n1aIq8r1omJE+L0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QTz98s6buU/KzLiLCH4orVCZMJGcqPWJsU44JjmDBTTnJdUHidTu62cUoM3mu/wSV
	 ynKgZAOWjL1cXWbSuMs03sp5QHtaINhvoYhPYiMEJIOCnn3UjG+rlus9hV5GrGJbKX
	 Y5sIrnsT7+E5vsyIgBGlhh//J2cYAAlCbt7gGHSM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 363/592] libfs: end offset readdir at positions past DIR_OFFSET_EOD
Date: Thu, 10 Dec 2026 14:37:14 +0100
Message-ID: <20261210134041.562904425@linuxfoundation.org>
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
index 028f2cf729d5d..b4664a864689d 100644
--- a/fs/libfs.c
+++ b/fs/libfs.c
@@ -559,7 +559,7 @@ static int offset_readdir(struct file *file, struct dir_context *ctx)
 
 	if (!dir_emit_dots(file, ctx))
 		return 0;
-	if (ctx->pos != DIR_OFFSET_EOD)
+	if (ctx->pos < DIR_OFFSET_EOD)
 		offset_iterate_dir(file, ctx);
 	return 0;
 }
-- 
2.53.0



