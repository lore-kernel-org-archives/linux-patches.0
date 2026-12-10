Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917329;
	b=0uXb/a3nFpGac+8YlqLbrhGdiC+HgAayLXLuTZVkmcB/RGor1HdlPxhsz+4RM6iMHXwr
	 WBAGklR7TENWV6thhDM+CA0BxtdodQEYlxVh9WLsq16pg0VOLd5CykHeJ47OuXreXKGp9
	 RODCcFsL3iX2iDSnfNDWVa0RHn8wlYJhVJfoixrwrDZyhFPXUbbwK8txBf6PIyItK7yty
	 aedF7Cq5LrLACftomBQXuB3ydzf5hacuZJWZOPfzbbbZT4bvdCZCb379ouS9EIkbevn84
	 I20nGTODjrYDT8wHC6M7lBnA7k4ZyqQJPDw/Yydht+kfcJOhdj5MQvBkkIKhxdT+Yng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRxurnfnd6fQ9YLP3YUycFLijb41j9aZBfN7y0HsIGw=;
	b=wlqZQaCm7VrfPLRBM+AGtshNQ8xJSnlCnDR1WWL1J2V7K8JdIXxAwOezW61PGf5x4Z1E
	 JmtZVkwiSJBkaO7WM6BxqQwIOqCox7seWAu7MJTf3wsyGVlv9+6epVk8uzfjYPPyiXHSR
	 07DbgerQfZcE3UzeJiioDioeAS6F+ae5c/U0ve/ADXf9gMmfKd2s1paPalaLqDrQnW3og
	 7Ei7RYPzubguzYC/+eIpFYtzaSwv+3jOWA9BPDaCBlXOSgWBAg6kQaqv1X/KIKpQ+6RwW
	 pqq24j+Prd1MhvzYZhH10bAwZmm8XZpqKy12Lgb1f9+cIbPDMhpWis4KeaKqbhIh1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0boEDO1q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B95C606A682;
	Thu, 10 Dec 2026 15:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0boEDO1q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF581F0092B;
	Thu, 10 Dec 2026 15:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917329;
	bh=XRxurnfnd6fQ9YLP3YUycFLijb41j9aZBfN7y0HsIGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0boEDO1qTYj7B0LX/JBlHNpQjj2MsQ7qZHHSAyI0BsTKHGlKIfYDtvqeTyFXlPd1Q
	 LGYamnffdTPCcn7XicsyU+JQ0rHu06aXJBYqjV/u0M9lDf9f5ACYPBFs3ORE1N2v6W
	 0vT1RQ+U/FNgUB08iEnBIXMoqzsO4CLnbSYxeTiU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 142/443] btrfs: tracepoints: fix wrong order when printing extent map type
Date: Thu, 10 Dec 2026 14:35:45 +0100
Message-ID: <20261210134023.825840246@linuxfoundation.org>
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
index dcb861e813f2f..20bf5c673370e 100644
--- a/include/trace/events/btrfs.h
+++ b/include/trace/events/btrfs.h
@@ -269,7 +269,7 @@ DEFINE_EVENT(btrfs__inode, btrfs_inode_evict,
 		{ EXTENT_MAP_DELALLOC,	"DELALLOC" 	})
 
 #define show_map_type(type)			\
-	type, (type >= EXTENT_MAP_LAST_BYTE) ? "-" :  __show_map_type(type)
+	type, (type >= EXTENT_MAP_LAST_BYTE) ? __show_map_type(type) : "-"
 
 #define show_map_flags(flag)						\
 	__print_flags(flag, "|",					\
-- 
2.53.0



