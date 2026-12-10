Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912111;
	b=Ln+og9yL5hNM5fObEIUIbGPv1rJc1F3pLCN01KsbjmOFJF/YbLYrN/rvSYPyQLRD54sJ
	 iyBRXuZUUWpwFKpLg3hhtnU0avvcEe0z3gGIfm8dpjg3GzXvvTl62uA6P8WO6tPpRb5Ua
	 /RTYkjdzDTjfZyDdrq4pU9WrSY6/84mX0z+AdZIvj9CGTQABtDmIni7etq/DGQxnr5G+5
	 v2be6YmdMXR2AH0wPFIj8JDroPeYwJspHdefradwkymoihRmywJD38iObBvyW4DqHJ0ev
	 ACq71eMuAiIqFUJgBmBZUXoUXDa+yONLJARQrSLiZGmw7rp1TvUquDdJgtHCYi0/UxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qsxzXCXGLiykPL1sUFTu+Tq9oYgaMDsrMzvPqbFY+bo=;
	b=z8XY9klTF9m2715l3oED4dJQmNZCUgYKTZrVFrDorr/X4nZYNd1DiZcUR82SrLHkcqns
	 UdUO8Vt60yPLfbP7uyZ84Qjz9+AzVFulUawLCu7Mvg3BUOykzup4tq9euw2D/RDEutsim
	 W0pUZyUwxLNqWtD28Qb1iNVOtjJSZ0i1BCxh0fAy5u5R9euQ/JvijJSwQ7gv/RUKUIpvF
	 tB6Q7plL2IK/6B8RsAuuOTp0J1Ppi9aRnAczVAaWoaQUbdLtJOB4298HvUh67ZS/QUtng
	 Q+uapIRnzRXkgsQP440leJrTS81gibUQyPwSy6khgPIUbhVFPFo1hZ0ZflUkAODg5fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=THLEMbmO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF82606A338;
	Thu, 10 Dec 2026 14:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=THLEMbmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37441F0092B;
	Thu, 10 Dec 2026 14:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912111;
	bh=qsxzXCXGLiykPL1sUFTu+Tq9oYgaMDsrMzvPqbFY+bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=THLEMbmOnsPjqQi0PLHPvKuK7rbVEB+gmBY1/m0JlBzQH9pEEeYfRHaKBbitw+UIe
	 qbBxZLAv402akQJVSHnoO3W1Dm/sC261DeodmEYRSXOwiWGqyjZ9L6n/MPi0uyWPzx
	 b1k7YutS0/BXTF8JulqhMPICZkKo4chFwzMURvEU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 199/588] btrfs: tracepoints: fix wrong order when printing extent map type
Date: Thu, 10 Dec 2026 14:34:31 +0100
Message-ID: <20261210134037.250286345@linuxfoundation.org>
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
index fa090a455037a..8dcc5f4314e53 100644
--- a/include/trace/events/btrfs.h
+++ b/include/trace/events/btrfs.h
@@ -267,7 +267,7 @@ DEFINE_EVENT(btrfs__inode, btrfs_inode_evict,
 		{ EXTENT_MAP_INLINE,	"INLINE"	})
 
 #define show_map_type(type)			\
-	type, (type >= EXTENT_MAP_LAST_BYTE) ? "-" :  __show_map_type(type)
+	type, (type >= EXTENT_MAP_LAST_BYTE) ? __show_map_type(type) : "-"
 
 #define show_map_flags(flag)						\
 	__print_flags(flag, "|",					\
-- 
2.53.0



