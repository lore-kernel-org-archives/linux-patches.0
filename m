Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916606;
	b=aUN5c04UidnnxCOMukzD6VVWbIRaJnI/WOd52sf5g6SD0snIEzWf+goyZkHY8guLvavv
	 cXoMNLvZTzqFYMTOqttapnPR1erdGa9NCjwAirqc/mbMYYI+I+D+79PDCLT2Yf6sRJFaY
	 WD3sx15jN6E/+IXS7eCVi+NIpc35Zeg166bgw96oP8SsZbEf2uVvgh5Zdu9q6SVYMGyno
	 473ElFcXHbpQbFSDs63XITAr438+ghy336RfISxl2iHRnpZXloXBQUsE8QPqG++dY/fM4
	 to6Va/vaLaiM1d/AAFBji4dO/cb4h9/yBq3ZtWAgHhEYf5YhgWT3DaxLSflKfcvgbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dD3XXvGFKOkeBQxcmVN/TZHZvLPifVEia2rIfSRgbYo=;
	b=XbsDUUefM8hAAPPcPPzK31LpnbubND9nW1tetKdwFFx6HvnrhrHIT25ANVw1zU5ENWYK
	 gJaw7wBAY2SF+3JTHp1RCwddZfccrPQ5TrL9If8DYbD4jWrbX1FTmdpZ2W1+O+IUCBeI2
	 f1Iiyxd5LbNCtSxpyGeuKCEFeOZLqxUiEVqWx0QSYEha0TcuxWs7HH7VmDOS24zjhFvXI
	 98QUmwIUButdN00rT5xwS2vE4EeNx1pu2NL/np+U4Vi4XZWZwgWAr6PCt5R7FJ73ro+WH
	 lhiHuV8MqiHUz9g3li8qD21S0VGdrIQrgYRp11uUx/+u1Y1cFr3nFiW5ZaJewaAKQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3IO+F7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126BF606A329;
	Thu, 10 Dec 2026 15:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3IO+F7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E391F00A04;
	Thu, 10 Dec 2026 15:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916605;
	bh=dD3XXvGFKOkeBQxcmVN/TZHZvLPifVEia2rIfSRgbYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3IO+F7fYKIyJ2kchEqqe52RmMGqMUZNr2Aw1N5cfB84R+Eu29xFJ9QJp/JgmpqLG
	 60yqCUtZ2Np6YPhoywsmJuK7fBG5ZYBfyGkQOIardZ6rTBMi657rDtOpdCRatWyCkt
	 rEUdOdEH0Qsx/5EBLMCnsLYpiD6EGI2fi38U2dnM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 397/502] fuse: clear the old EOF tail before writeback-cache writes
Date: Thu, 10 Dec 2026 14:39:05 +0100
Message-ID: <20261210134033.679542005@linuxfoundation.org>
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
[ sashal: Moved gap clearing from the iomap buffered write path to the fuse_write_begin() callback used by generic_file_write_iter(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/file.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index aa2da240e5ac7..08af302b712b6 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2409,6 +2409,10 @@ static int fuse_write_begin(struct file *file, struct address_space *mapping,
 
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



