Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915132;
	b=or/NEbfgFVeqKx7b/eceai9164IKLU3Uu/m9gnZMS7HzYCcv2B8jOBU1922cXdkCl7vw
	 7AUNHjouJmlHmlcDntqkDbUZGksnv8GnQWzWs/8oZz3LY8INxaHIhQ6+9FKAoZpkrvaH9
	 XUTRigJkNpGZQqoFg9LaD/iAUvtYss5oEY+e5RK3nNnqMc9zH0UY8LARCMAulvkN5ImLk
	 ejijKcQHglNNXXmwEVilzSa2tyBLbFrl8lAK8Gby4V1q8QGknGSlMM1rjmJudvBjy0iGA
	 aeyb2tHStg2mtsC8AOlQN1kze/SWDEuq6k/KLa0/dObgFnrBiGgQOHdhz4UW+ILpO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tKTJiI9oJc1jSJLquk9DvvdROnuGXsYvyQeOc1dmIOk=;
	b=zzs5uldw7gd0UYtq9UK1KSM+PMBFpGVJXaO2xFgUM34bYF0TGabaSxs/TXA0oFnEZH1B
	 3LWb3V1PwjEIWCUZP/7ImxzcZulW3Zo0aHXYKG1/Yyv1hHSwLn4reMFDATU3KyvWG2Mql
	 14Wn0Ai7bWziklxFXQrvCoPIFWLHJz7mel3ky37YDUGU2EmDQSOxZdQWbplBf+akRyrYY
	 oUgvGYSFARuAm5lUGoQH46rsnXzJCg8hLEpZoMBiocb2uhG8D1BMTqggfA/GMvNndoIfW
	 tZSDER01X8J053SzknM9Ee/+2IDRlzQGXljWDo4IeZBaZDF5TpldzQw4vyth6XcCuSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hN4k77Sy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAF3606A31A;
	Thu, 10 Dec 2026 15:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hN4k77Sy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2AC1F0092B;
	Thu, 10 Dec 2026 15:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915131;
	bh=tKTJiI9oJc1jSJLquk9DvvdROnuGXsYvyQeOc1dmIOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hN4k77SyA9vdRO9Nfa4AoeaLHIBJcNY+8hosElPH07kcHbdoBSofRtEgpp1brMkuZ
	 9zUPKDxEHVsFm/pDJ/cmTTEP6bklmQKLboGjUf6lOqSTnQpwCy8wyJ+J7Vwor8zWMK
	 NPyosj6lHkK329HTa5w79ZjjOuLfSK85cwdBQ1VU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 475/592] fuse: clear the old EOF tail before writeback-cache writes
Date: Thu, 10 Dec 2026 14:39:06 +0100
Message-ID: <20261210134044.307129529@linuxfoundation.org>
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
[ sashal: Moved the gap check from the iomap write path into fuse_write_begin() before it locks the folio. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/file.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 89b6021a428eb..6eaa85819531a 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2473,6 +2473,10 @@ static int fuse_write_begin(struct file *file, struct address_space *mapping,
 
 	WARN_ON(!fc->writeback_cache);
 
+	fsize = i_size_read(mapping->host);
+	if (pos > fsize)
+		truncate_pagecache_range(mapping->host, fsize, pos - 1);
+
 	folio = __filemap_get_folio(mapping, index, FGP_WRITEBEGIN,
 			mapping_gfp_mask(mapping));
 	if (IS_ERR(folio))
-- 
2.53.0



