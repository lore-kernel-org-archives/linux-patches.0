Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439944;
	b=ji3zAbxi0Si8yWEUetwhmNEz2/wtKkXheZlDungaEDVPxY4G/C2Hwj+oCP4VJpGVp6Ld
	 M0Pn6LUO/GgZBKYuTBBF9BWyG/LLTLsiTyIEcMvdcyph0zwxtJbe2+29TmksfEtf8y4mN
	 hhsd/A8IXxtMnUMcXC4S1FWzUoWeVIeVRiOLhmxf9WR8hMplXtQeIoMQEzk2gO/jwE/bt
	 ydYJx+hYwzebQcWX51yAb7k8rQd5wulRqbJINVLvAZOjHYunWtBHpHqFFHuXteXz9G8v/
	 YssOHxKt3XhxdhfoTxbYvgghif2knl/rDpdCy9DiYVtEowedGlT4IlwAqDDZQbxQN2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+kEOWbYZU4uB3nqNalAw44DT+BUQKN7HmYBVbQDdgCw=;
	b=nmtZQ/3zQSQ5zUeKDKo2n+q/KSZAwB1oIJbw8Z01CwiT9xgDU+Xqke6PHkfFrUz6QtXr
	 uQLBzEmIdFc3O7J0AdtvmmzFvuJQ3UHXOvtqSp1O3C3OnjX5X3S6k0KGZ95YUjxJOQp2t
	 2szPzqyT1vIMt9cBRShW1yO95Me9P+9xGqT9djK6ddF8DXs/P15wq5iF+86YDOl/H9Scl
	 Y6XlkhGMT9rAbbeqrvj/jmruSxA+Jz//Q/gpFFsLrWLtiGmMbHU2rNHXc9JwvUsPbDu5e
	 c/NBwXtRi/9WUQWDjIvxDgVCXVTYnE/AhBJVUTrV40hICLV8mtlnJLvZx30NfNF4eGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xCBI47P+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28741606A31D;
	Wed, 16 Dec 2026 16:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xCBI47P+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3B21F00936;
	Wed, 16 Dec 2026 16:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439944;
	bh=+kEOWbYZU4uB3nqNalAw44DT+BUQKN7HmYBVbQDdgCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xCBI47P+cajUOPDXAH9w4yySp7CLkCtX+clgFWOTtEXiCjvdX7lQVaklrXWGXf+MC
	 7EMjPlm9eaAxa4orGpcRyOpwjmHYOsnRo8VZwsLBOtgkzU8I5R38f9PNeC2kQiVc/b
	 5bid5/r+WDUwWxhPn+tvrMhr2OtDpjmTGo4nW6sw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 876/986] ext4: return -EINVAL on hole in ext4_convert_unwritten_extents_atomic()
Date: Wed, 16 Dec 2026 15:52:15 +0100
Message-ID: <20261216145349.936023919@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Ojaswin Mujoo <ojaswin@linux.ibm.com>

[ Upstream commit 43fd15ef7deb3fb6dbf749112c80046e3c1926fc ]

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
[ sashal: Changed %llu to %lu to match the unsigned long type of inode->i_ino. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4981,6 +4981,14 @@ int ext4_convert_unwritten_extents_atomi
 		map.m_lblk += ret;
 		map.m_len = (max_blocks -= ret);
 		ret = ext4_map_blocks(handle, inode, &map, flags);
+		if (ret == 0) {
+			ext4_msg(inode->i_sb, KERN_ERR,
+				 "inode #%lu: block %u: len %u: "
+				 "hole found while converting extents for atomic write",
+				 inode->i_ino, map.m_lblk, map.m_len);
+			ret = -EINVAL;
+			break;
+		}
 		if (ret != max_blocks)
 			ext4_msg(inode->i_sb, KERN_INFO,
 				     "inode #%lu: block %u: len %u: "


