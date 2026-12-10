Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911151;
	b=DCJcjYlc16o3xoA3KksN4yp9jHXu2UrO5MvgzUotULxFkfXZ/+n7eUAYcmkZFiFjJrcz
	 DgqmNV8iuOnSdGKAtl+WTDssghUHdbnM2fHlDLW5tcV6mcHFu6PePDANNJaf8m+k+j3wA
	 dTTlxLhQ9eP0spDCUsZTAkmqYbKRzl32f5ta0zcD/tn63ASvGGDJ4fwek6rCuYBBXggRq
	 Y/v9f6l0+8BIiFw/xYDh5U8cu1IDx+QytT1vdaMdQQ/xbiVLmo27WJqsy7Q7JMEEKBFTw
	 +gWz7/e+uh1dH3C3Ke2YrXaQKrfcZuSeEroOQWwjg6ytjJ6G3Jc1Ml78r4OatoyNxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h6w/v6K9rQvsBq9fnVFmmdF5LH57/nt2ZLgRfm8fqXQ=;
	b=afpG/U9RTTmiqt31NauUFJdvMFTaZTeYPd6FQHpvPlZy5mf47QeECdgJkpfaumeMC5sE
	 4UQUtwjc239jloMF//xIoITapBzyaTefx4EJv6WpcFaH3Zkx12P9PbakTu2hJok3kfd9g
	 0Tz+7nU6xKPdG/WhDKAKx7bamyeplXn6FvcMBHotML1R4OBaaQ6H3ne6TPGbEFUnByNvB
	 6t9l/TmO8l/y49aq/wGCLBs0p6wqNhB2z0I8/h7dkdRFRrF+NoP5a3rvzmnHpqjOLFPof
	 25kvFjgbfn2gYv7zzlRa3DbJhcVQNSfX/rVS4XWaajr/n7j5q6bln2v2LQvhQWRycew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QdblX9Ye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB65D606A31D;
	Thu, 10 Dec 2026 13:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QdblX9Ye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3728D1F00A04;
	Thu, 10 Dec 2026 13:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911151;
	bh=h6w/v6K9rQvsBq9fnVFmmdF5LH57/nt2ZLgRfm8fqXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QdblX9YepWk/uDUw8abPXC+afku97G4W9F8T4KhcExZwXrv8GOLkIx4FcHLZ43Ovv
	 CMI0x/YV91rsTvRsZ6e2N29xix2zMLvmhZGrgvjnECTHPpgfQjduSqi/00XBnPZM4k
	 nZAxIq5CievOzTbUAIfct3hh5rsDhY5zpbzH7AWA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 363/509] lib/buildid: Check the offset before __kernel_read()
Date: Thu, 10 Dec 2026 14:38:30 +0100
Message-ID: <20261210134032.968103073@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit adfc32b685e82b11c7a89dd7c3f489e0a30b27a9 ]

sysfs overflows the kernfs read buffer when a file dynptr reads a binary
attribute at a negative offset.

__kernel_read() skips rw_verify_area(), so its caller has to reject a
negative offset, and the sleepable branch of freader_fetch() doesn't. A
file dynptr has a size of U64_MAX, so an offset of 2^63 or more can pass
its bounds check. sysfs then grows count past the buffer that kernfs
allocated:

    kernfs_file_read_iter()
      buf = kmalloc(8)
      sysfs_kf_bin_read()          pos = -16, count = 8, size = 84
        pos >= size                signed, false
        pos + count > size         unsigned, true
        count = size - pos         100
        sysfs_bin_attr_simple_read()
          memcpy(buf, attr->private + off, count)

The fix used here is to check the offset in the sleepable branch, as
rw_verify_area() does.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20261203163126.48697-3-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/buildid.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 1331d29b15d16..22bbac1ee02f4 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -107,6 +107,12 @@ const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 			return NULL;
 		}
 
+		/* __kernel_read() skips the offset checks of rw_verify_area() */
+		if (file_off < 0 || (loff_t)(file_off + sz) < 0) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		ret = __kernel_read(r->file, r->buf, sz, &file_off);
 		if (ret != sz) {
 			r->err = (ret < 0) ? ret : -EIO;
-- 
2.53.0



