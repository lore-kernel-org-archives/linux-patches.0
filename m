Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380909;
	b=GyzJBV2KD7T3s6yZ9P9K8nHjvam23uK9P5eRckbl03gW5K4aKs3qSLdzHfE+qDLxlQVZ
	 FO6iySvSSYKn9T3lRT9U3kfZ9BFRlJFnbGiUOuEb9A8C/1JsNb+bxFnrZkUxrvYwFdEds
	 k0gQC2qc8mtz2yoI3if07SAP4b8PUWwCslK9PMdwSvQ5YAVmOjeUASqiz4Jy8M5EeaRce
	 lxW8riz7fmP41dEoBdjgYyP3xJrH47yUtDZPpwhejqJhzj4Q86KF8Uv6WHvhBU9fGGexE
	 R/NH22MVHSnmqsStI2lI8TypodX1MQ/zIcMtwDeLb/P/W7shkSukFaCPZn6nxdayrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VUi0q15HTfT3ZCvr3x5K5TWUdCUYU2/FiWuOq2EA8P8=;
	b=0ydVqf4SrSbnWLf0XtUPYJ8dbSa0w/UdCxb1+g9O0OIceOV6VWntrZda7Vu6N7j/rnVc
	 f0UCQt0xcf/3v4QRyoZiWqu4YKqmfYFfWvo/Wb75kCiGEw5Y5i6OyOvF8s+0CR8srqGQd
	 fbgLWfgCK8qCKqQo6lBIbv2629du6JvEOtJChf+vJULBQcxs7Q9iUn4ffaqQ98FQaiQNZ
	 fbNfEcOXOVKLyIyvOps7oOAsFvJx8ly0GQ9Vk8Qcq756CJCfnVuapjQMhzHq+wGOicjmz
	 GabAgKp6kPy09MJkbdqsvMn1Az+N3O2w/s1Eiu0+AXcOxcJsuPAxerh5j6fYdY95LIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IX74YBeL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A05C606A322;
	Fri,  4 Dec 2026 10:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IX74YBeL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FD41F000C2;
	Fri,  4 Dec 2026 10:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380909;
	bh=VUi0q15HTfT3ZCvr3x5K5TWUdCUYU2/FiWuOq2EA8P8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IX74YBeLEJLvQ7Bd/Gx2L3JWIyVPHHUfMvLOwzvnFHLgKWS35ss+aS1nWf5zPJWuc
	 oV+HZZlhWsH/6mJXcmrH1reoqSzdp1vPcmcBnhIiPRmhHe5PYR5MRrVEKjUyTviIx0
	 edIFXooaafOZzJxK2FUCHk4FrB77XUJVSNZFWG8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 7.3 475/742] fuse: clear the old EOF tail before writeback-cache writes
Date: Fri,  4 Dec 2026 19:05:39 +0900
Message-ID: <20261204100647.767205313@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit d9013d15b9379b323f1bcdfff7e7d96df537268a upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/file.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1546,6 +1546,11 @@ static ssize_t fuse_cache_write_iter(str
 		written = direct_write_fallback(iocb, from, written,
 				fuse_perform_write(iocb, from));
 	} else if (writeback) {
+		loff_t old_size = i_size_read(inode);
+
+		if (iocb->ki_pos > old_size)
+			truncate_pagecache_range(inode, old_size, iocb->ki_pos - 1);
+
 		/*
 		 * Use iomap so that we can do granular uptodate reads
 		 * and granular dirty tracking for large folios.


