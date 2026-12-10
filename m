Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910715;
	b=ua0LPRCZgXz2BSb/Fd83tW8S72su2zKwXhyFIGVkwLCgsPqIbDqwS7044u/9DjsIkFeJ
	 dxjBtmiGdR6kXVuxA+SJs7zMIW3eun+/IfLM4TLEe6CNZZ9KW3qwKnNQKGsxb4mc/Btfq
	 2kYzx0Wq7WBraoxko18wpJ3mT89Qq9uGdEK+sxOxaL+t7dPv+kyue+KrpbaQ9DPN5dFD5
	 P9xgbAd322BYVjftfvkPKdDWZWn27CEIINvtZBQDLV4qPCz7c01whkV34WVVfGqlI5GMk
	 SS//LiHLQ8D3pvo5jSVt9PjWYkr+mnXozjtNt85ywHcprwq7FXqhyFDJXW01SmaWmvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iPTQcnDsGE+xq4WB36/Dz97q2ZdZRTinsC6JnVtBQto=;
	b=x/61TpbsiclH2mlStMEjafZafwTAdrCPr/I7LOveeUaAH4R7JKHlwoWAwNJoM6S9o5ZG
	 nXYpVextj9hBwiTQntk/8vV3xEBPXh+PYf14BMkytIt8KgC637KIOeu1zWPmFTaujAcnf
	 g+GwMjkQ+k1vE4te7BgNrkJBPtZY1hOAOTMUAevvgRctpTLhPg4wW7C9jAxCykUZHmYMb
	 vAbNmAJtapM39PXaY3NTyy1K+r4WbESLzz8txeyEPW+Vbl12Uu/DTx0EgLZEeRIEDAGJP
	 effY8y1a+8LV8YHeBaGE8Be5E0IAU19mzmiIGM00UE3cLOTQcJWPcoiptYtdWePeXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nbRh/GH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81BD606A31A;
	Thu, 10 Dec 2026 13:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbRh/GH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102431F0092B;
	Thu, 10 Dec 2026 13:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910714;
	bh=iPTQcnDsGE+xq4WB36/Dz97q2ZdZRTinsC6JnVtBQto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbRh/GH/hCd/8WACUpApNu7GMD6OKT1JqYzhjMbXQ7Yuegrg2INcOTxHPm2vHJMY/
	 jetAeiipbGpiucd/nRZsm6QAf0tvP4WzDN+8UbQ07l0BV1Jdgx7lbWZgLr2tbnOYM/
	 eKueCbwzPtxMAXjbWvj4E3TsgpKo85aUrvo83y/M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 212/509] btrfs: tracepoints: fix wrong order when printing extent map type
Date: Thu, 10 Dec 2026 14:35:59 +0100
Message-ID: <20261210134028.988901794@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 059a83670a1e626ca5a44b9f055e4323638a47d8 ]

If the type is >= EXTENT_MAP_LAST_BYTE we have to print a symbolic string
defined by __show_map_type(), otherwise we should print "-", however the
logic is inverted in the show_map_type() macro, so fix the order.

Fixes: 1abe9b8a138c ("Btrfs: add initial tracepoint support for btrfs")
Link: https://sashiko.dev/#/bug/linux-3be22632-2176-447b-b5bc-5906fba873a8
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/trace/events/btrfs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/trace/events/btrfs.h b/include/trace/events/btrfs.h
index 6ecfab97c1a90..dd862d1f2a2cb 100644
--- a/include/trace/events/btrfs.h
+++ b/include/trace/events/btrfs.h
@@ -336,7 +336,7 @@ DEFINE_EVENT(btrfs__inode, btrfs_inode_evict,
 		{ EXTENT_MAP_INLINE,	"INLINE"	})
 
 #define show_map_type(type)			\
-	type, (type >= EXTENT_MAP_LAST_BYTE) ? "-" :  __show_map_type(type)
+	type, (type >= EXTENT_MAP_LAST_BYTE) ? __show_map_type(type) : "-"
 
 #define show_map_flags(flag)						\
 	__print_flags(flag, "|",					\
-- 
2.53.0



