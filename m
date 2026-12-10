Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914301;
	b=lVDmVmHX56IVIsK+pSnv2HjVjM3uj8S4/rrQUMCyQKtpeNVyl1Jcucwi/mIPRCAeMfvy
	 4PKazMZPJiciLQuN6hMJnp6ZpQbq/LMYplOlZ+idLflz22WSJ5qypfLqBqzVmrvlGVbWl
	 VPWTL9fyjYKqHNfQVHNlwRUn4Z2MfhlyU4zQkVQe4zLO+b/WG7y8EgCKNru3tV+gQynPw
	 KPd/oNhuWvEItpQgJK+6a5rTva+Bj3vUQJaovA7HlxIoodA5E3B7sA0LurpxolLIfs3/k
	 vbaohp7lTgJdZ+x04G5NHdrR83qLAS1GX8w0Ip4ph8JC21i00vx+nMe4vh2wkREVCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Eftf26rU5Ymon2Z0yjgb8od3T29fnNsaL+22LFIRU8=;
	b=I6kKFtS8HVBsSq969Y8y+VGah0N3fa9x/YYx9GKsZw3CFQirDbXqBpTB6nITugbrwan0
	 IrIkzUvRF0SX0TR8gBKg6H1lW3gUZL6mOowH9iv9GmrpN9qBT4enlqFU0HnrG4vYHpUt5
	 gXj4Q+AROLsuQ7K28ti7/LFLgEtmVYrIqHComht1LDjmAgLgMY8dbV1Jrl4otdEaEOmoZ
	 6hbw2n3m0ksfyARhshfnCcl0dLHZx/GpJTSlXtEZOcnCOaFHZrhfsGFJeUoAvpV0HZGUx
	 3ol2beB9z+qHWb/GzQhVdKPWIMsFirhrAgK0BPg7XSE2H4ijzgMT4Bwi8t735mjctyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYXBGrdk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF55606A31A;
	Thu, 10 Dec 2026 14:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYXBGrdk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE961F0092B;
	Thu, 10 Dec 2026 14:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914301;
	bh=9Eftf26rU5Ymon2Z0yjgb8od3T29fnNsaL+22LFIRU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oYXBGrdkSFkUbEmFkh557AMRYJDRnPhkLS01ztq/AWAaNvg8W0poX6t8xhvlNpadu
	 f1DQTkvfYdGW3B/iDVx8k0ZWG3wu/d8At2Vh+rQN5+2cvpBW4wz4LlskOZSH/9AnET
	 IiNQHP/iP7NBHe/7vn+38X2Lv0DCX9xu4MsolF7g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 218/592] btrfs: tracepoints: fix wrong order when printing extent map type
Date: Thu, 10 Dec 2026 14:34:49 +0100
Message-ID: <20261210134037.996890234@linuxfoundation.org>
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
index 6382a570c76c5..51f5b5647c89f 100644
--- a/include/trace/events/btrfs.h
+++ b/include/trace/events/btrfs.h
@@ -266,7 +266,7 @@ DEFINE_EVENT(btrfs__inode, btrfs_inode_evict,
 		{ EXTENT_MAP_INLINE,	"INLINE"	})
 
 #define show_map_type(type)			\
-	type, (type >= EXTENT_MAP_LAST_BYTE) ? "-" :  __show_map_type(type)
+	type, (type >= EXTENT_MAP_LAST_BYTE) ? __show_map_type(type) : "-"
 
 #define show_map_flags(flag)						\
 	__print_flags(flag, "|",					\
-- 
2.53.0



