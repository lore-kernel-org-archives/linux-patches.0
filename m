Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441213;
	b=FoQdrRTu3IxrECZBjXvipknnjxnDYlx8ErxFuEL3LdpnB9NZpcxdDz3vsv56RZI8tt8o
	 VhN8qwZim0mSInYo8AO6bOZ0h4c95/xOZsCzpSB9jh0CRGWYE3z/TFQqRw0KmbhD3yQAT
	 vOFaO+/p6dg4l/jCiuJLf+RmYUHWdKLiBt2isIMlD3IMr4G0kIF0709OoVryU+Ma/DscK
	 ymtSIvGLgE613gKOLs805HOdfKDm40El8cF7Cr4ZIyoHWiTUwUbFgXfapLjM1KhrO33vb
	 Z7X393jb2/4FiybXST6h0sbPhY/1YIPRZbZ5+soX84PPXdmYZY3yDNcAxw4SLpIckmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qxwT+sAaUWaksClJOioAVmlTkZinJJl4BFtBJGYVw58=;
	b=G0SO99io1XqdFvoyeRZ0RltcvesTlD2kzB2t0vM2m3mXGwaK9ObPlZ9Sl2Misv9y2Nye
	 O3rykVczUSX6TlfZfbsbkOQXnSwSaCsAlZb5jccRYChLxyNU5XvOD1w5UUzE3cxyTTtoo
	 iLiIK7ErzxPta3tbaXKHEJeVKIY02o27t7WxgeduuU79humDeuaGcqhmzk/DfqHrcbYW+
	 gywVrkVQBRV/ojJZh7pEIISc5tsci7SXsBWjy0qdDz2giD7RqRk5rOvIAsyCGiM4slWL8
	 L+0p1hgqkXOHCpE41Gh2MkcdRPezNukqbF3pDOWEJLebyp5W1mtCdESl41CNOTxxn2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BH7OUpWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD69606A68F;
	Wed, 16 Dec 2026 17:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BH7OUpWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB66B1F01569;
	Wed, 16 Dec 2026 17:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441213;
	bh=qxwT+sAaUWaksClJOioAVmlTkZinJJl4BFtBJGYVw58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BH7OUpWPf/OceeOcRkt3vINu8eXxDb1K2R6l+hcOV36A+JeHu0gMw/qoE2mH5U6lt
	 rCXMALDj5OxBJI3lPZeiiCao7xl9JCNlr1W9kilSsdCAhR36HfQEVoIrF2N+J05f+x
	 +w94NFkneY5+L96XD4EzP7bpYiOuBVUGO8Hc7Awc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 342/747] ext4: cap migration extent length at EXT_INIT_MAX_LEN
Date: Wed, 16 Dec 2026 15:46:52 +0100
Message-ID: <20261216145315.219934289@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit b0a3f2c102e8c718e03be45f831e279ba9f6b112 upstream.

update_extent_range() keeps merging physically and logically contiguous
blocks without limiting the accumulated range.  The maximum length of an
initialized extent is EXT_INIT_MAX_LEN, because the MSB of the 16-bit
ee_len field is used to mark unwritten extents.

finish_range() can therefore store a range longer than EXT_INIT_MAX_LEN
in ee_len.  A range of 32769 blocks is stored as 0x8001, which
ext4_ext_is_unwritten() treats as an unwritten extent and
ext4_ext_get_actual_len() reports as 1 block, so the migrated file
silently loses its data.

Stop merging once the accumulated range reaches EXT_INIT_MAX_LEN, so
migration creates several valid extents instead.

Fixes: c14c6fd5c56a ("ext4: Add EXT4_IOC_MIGRATE ioctl")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260910034000.3155420-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -70,7 +70,8 @@ static int update_extent_range(handle_t
 	 */
 	if (lb->first_pblock &&
 		(lb->last_pblock+1 == pblock) &&
-		(lb->last_block+1 == lb->curr_block)) {
+		(lb->last_block+1 == lb->curr_block) &&
+		(lb->last_block - lb->first_block + 1 < EXT_INIT_MAX_LEN)) {
 		lb->last_pblock = pblock;
 		lb->last_block = lb->curr_block;
 		lb->curr_block++;


