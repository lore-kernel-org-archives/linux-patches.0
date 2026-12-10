Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917911;
	b=nex67aZouoDXNg+einFCa39eSR2YCLvnc6xOnLkrGVqLBuLDuvFIeZKy2u3c70DCm4+I
	 GvH6g3x9bmiWO3hK81l+gqhUMJwI42Hc1nnBFM0W6pSrEGM8kS7Zhlyc8W8S4P/4htpaX
	 YdoKupcAgM485Hr5erQKwdfErTUMy+EgvcoRNLHh+tRblxX4lN7j/lw47Y8oFKnFb78wy
	 WULeAAu2LYcmNL4SIaUXDKSOR3p7D+DCogcZvTBCTlpaEfKCGVJNuEszQGXioHaiCOYKO
	 Gwzf3ekJUhyvFiSWuoTi+XdZ1o6WGtvrzvfuQqscemWFGDe8RujZgB6rDHTEYffNNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tEnfqp2nM/DKbhcOqcCj4+2L7SjceroBaVN/frUoWEI=;
	b=2DxwOwoT+GP++PghBTk4x67E96D3/JTgOj7BHUxLRhxThptgrxdJ/OOEhbfEUS6lBfyf
	 8AyG6Yt+NBOAkuER14V7oXBwna3VcxeevgCASpxxxWI8uE71aqUl4X9wndEGO1tS6wBs6
	 1luQwpXnyl3+YNg14Q33VJIahQGbMR7N4zqyCvcIXkjPkQS3yTFfb1u/uFJIogJplvO2O
	 j1shp9lC5KBm8hR9iANzcAPKRFSxRyLw60tfMt1hpPRqpvXiJC0gxBDZa1BPKFdOXNHyB
	 hqFP4njP4afHf3R8V3C4xBriMHnV+iztjZLHf9eH6bedJbYwAhv9ado7aK45oJLdFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1lPV6sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144AB606A31A;
	Thu, 10 Dec 2026 15:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1lPV6sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661AA1F0092B;
	Thu, 10 Dec 2026 15:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917910;
	bh=tEnfqp2nM/DKbhcOqcCj4+2L7SjceroBaVN/frUoWEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R1lPV6srfhSWGlD4eAdBdcOD4ctdl18J2B6STe/nPthqlBDD03AvxTT3DU0h3+Gef
	 I3JD9F3RIZcVUzP+Cng+oT7UT6PcaZ6Cb9B13XVg+U9f2qTtoC0sJitXvsi0plTQb/
	 c+mOMzVxlWjqrS+xCEOAbH23vtPW0npx1oexNOYc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 358/443] fuse: clear the old EOF tail before writeback-cache writes
Date: Thu, 10 Dec 2026 14:39:21 +0100
Message-ID: <20261210134029.610486374@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

[ Upstream commit d9013d15b9379b323f1bcdfff7e7d96df537268a ]

Buffered writeback-cache writes go through iomap_file_buffered_write(),
but do not clear cached data between the old EOF and the write position.
If a shared mapping dirtied the tail of the old EOF page, an extending
write can expose those bytes as file contents instead of zeros. A later
writeback can also send them to the server.

Clear the gap under the existing inode lock before the buffered write.
Use the same page-cache cleanup as fuse_perform_write() does for
write-through writes, leaving the write range itself untouched.

Fixes: 4d99ff8f12eb ("fuse: Turn writeback cache on")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: Moved gap clearing from the iomap buffered write path into fuse_write_begin() before it locks the destination page. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/file.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 5d632a41ed496..d686cb637c0f8 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2371,6 +2371,10 @@ static int fuse_write_begin(struct file *file, struct address_space *mapping,
 
 	WARN_ON(!fc->writeback_cache);
 
+	fsize = i_size_read(mapping->host);
+	if (pos > fsize)
+		truncate_pagecache_range(mapping->host, fsize, pos - 1);
+
 	page = grab_cache_page_write_begin(mapping, index);
 	if (!page)
 		goto error;
-- 
2.53.0



