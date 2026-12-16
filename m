Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434594;
	b=vjkJSkCgZkF1RmYq71ULhh/AncuFHwvu0EurEm2kVErkKZpYPgmEkeLY4YX5cSayUg4k
	 lghCYQGX+xnGCNe9hq5H55przFH8hpCmcn/M8QO63jJYoWD7sP9MWwdrCn+U05jVgWYSZ
	 uyi5cwDJI0Xgt5PZBi7YTcloBNmuXbQlEo5eg4hbrqhnu8aYdqJ3GngNj48kdBJwzP4Xk
	 0AMlQuYv3ra4V+BZfr7OGXNsPJyNc8zmmtI9p6XhFek4KimFWLYhR7tVwHGYfq+x8aZdc
	 cG/jBSQP4KWrBYpuFvNqvVw8Mq08UtH6SP7RiPkslX4YohbCcpXvroSvhhH5F+SON9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSCAEhIny9vqDYezvaN6B+MsADu01RgSACQ1gRKJN4U=;
	b=fFQP7X+svLjp8z+ZGN6SKhhzuxISC9ZAXOidp22aPEG9wTUj5dvtZeyHOP6lPE7yYihc
	 DB4pEVcy3m6XulSAdRPQuHWbMgA85vUqQgLLuXd+Ijs/UKkd2VC5ugJ3k2i11x0XOnjRQ
	 L4Zz29Do5RqWEXQ5+8K1CTB4jX2NfSCPbbGrA9h0WxmLQGA+lNS6NXyNM/wQkuRt2FENZ
	 738AufX0HcaGqkocZY23Ssf3nWDIidyl0cfiHdQtf3nH1tX0iqm0XHWnwuTYKPeaagQnp
	 rR1BJwgQ9GAtTec0U1NdNd9OdPwb2SAfx5yJawBeUAkXH9BTxIgjbKJxU65xyAvo+GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=irAonI6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703DD606A31D;
	Wed, 16 Dec 2026 15:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=irAonI6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B701F00936;
	Wed, 16 Dec 2026 15:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434594;
	bh=qSCAEhIny9vqDYezvaN6B+MsADu01RgSACQ1gRKJN4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=irAonI6BP9Hqu2IA8stF5B0A303vRavTMS1mFgI7Eb+gQaXoU7C3anB91f/dBCNEn
	 eJ8plm4Da7IbY+eYlpTDfmn7hW0wm7VOgKxAqs1QIWrJdXnjMdTP4P6u4Fd7uzqlmk
	 c+LQ0HnD4kxl6aMyrjZxEISwmDoQe/DgC7rzPDcI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0399/1124] ext4: return -EINVAL on hole in ext4_convert_unwritten_extents_atomic()
Date: Wed, 16 Dec 2026 15:42:20 +0100
Message-ID: <20261216145352.391994313@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Ojaswin Mujoo <ojaswin@linux.ibm.com>

commit 43fd15ef7deb3fb6dbf749112c80046e3c1926fc upstream.

We should ideally never encounter a hole during the endio conversion as
that indicates something is wrong with our extent handling. Still if we do
find a hole at atomic write endio, ext4_map_blocks() returns 0 which would
be returned back to callers by ext4_convert_unwritten_extents_atomic().
This can be wrongly interpreted as a success. Fix this by bailing out with
-EINVAL instead.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261023-ext4-atomic-endio-fix-b4-v1-1-f91feb0b9613@linux.ibm.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -5099,6 +5099,14 @@ int ext4_convert_unwritten_extents_atomi
 		map.m_lblk += ret;
 		map.m_len = (max_blocks -= ret);
 		ret = ext4_map_blocks(handle, inode, &map, flags);
+		if (ret == 0) {
+			ext4_msg(inode->i_sb, KERN_ERR,
+				 "inode #%llu: block %u: len %u: "
+				 "hole found while converting extents for atomic write",
+				 inode->i_ino, map.m_lblk, map.m_len);
+			ret = -EINVAL;
+			break;
+		}
 		if (ret != max_blocks)
 			ext4_msg(inode->i_sb, KERN_INFO,
 				     "inode #%llu: block %u: len %u: "


