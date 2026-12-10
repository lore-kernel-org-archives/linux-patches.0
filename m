Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915865;
	b=MwlDyNVLjIPav18rzOhhGni186Ui0W4d06xys/r6hI5ZSsYxLyOp67g9GU8Wbns1lZqC
	 zYJxJOkN9zphWMGM7Xjioxr4yLBczA2iNIRnoaogazXwjdly33jBDt2q1kIvP6eot2yke
	 FQwacy1GQbgv80hEU1QWJ3jxD47wM3qrZO3j08J4hjtKqF4cYfkYe/Kx1jORh1fkEuylt
	 5TarXpmJNRQ6EcC7Y8c4lQM5bb3rWamOsORTlvWJhFA+XkZZu/in9G2vzzJg2oaznA6iR
	 qQ/Yj2oxwgHFp+XBwYR5VsIlwOiLI67fMnuOTsiXmGpXtriuCvpVcgRP7f+HLjqXZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KN/tOx0v4GtXx9gkuwHSTrevtuKZPXMrPJPBlzZfKFE=;
	b=oNZjAGpfIQxQ6BQjEH8GrjjvUU/NdRIHRQke4MDqC1WbZyO+qvmPbtlcY7h+3blXIVkR
	 AM7ZYYeEUfGv7begV/YVCQZ43rqKpVchtZzjrEH4eK5AkxvZnC+ji7Tif2KFJfOKqxNo7
	 hlIorSb080EFwV3z3IySiOZRlLBaxI/8y/fdnhDUUjY9BRHzooudT11JO36iQlYK4kSxT
	 y6VADg7lT+CeoInbWPFKa0BJ389d/Nelie1WUgLuYTrssAKHm5zFIQ+OJItl41HvB4uIv
	 NnbO24gzhXixHw+PA1Y3Sl3qwcqf1NXK5qMfzRIV9yJRJiwWgUNEJCHhLxmqzvBqSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KJITn8ME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A7060A2603;
	Thu, 10 Dec 2026 15:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KJITn8ME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C401F00936;
	Thu, 10 Dec 2026 15:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915865;
	bh=KN/tOx0v4GtXx9gkuwHSTrevtuKZPXMrPJPBlzZfKFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KJITn8MEphbf5wrFirvclYcxOfl3IQFB5G/F7/RhERh6VgM+Oc5Dv1WbCknBt8h7C
	 MCwtnVEzCjGTbyT1g4gSxM8XdGeYEKjmbk1mr4LFaRBHuarP74LMrvMAomZMgsHIOA
	 58AmakRL281ZGOASutB/+8dI3AhrsL2Vr9LiVliU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 180/502] btrfs: tracepoints: fix wrong order when printing extent map type
Date: Thu, 10 Dec 2026 14:35:28 +0100
Message-ID: <20261210134027.971760519@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index e06dbddc2872f..4e010ea361aef 100644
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



