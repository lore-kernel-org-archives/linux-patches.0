Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438539;
	b=D/nWut5d9xFxNRaNJ6rnb29pnyw2nvx19KgE+slNfuvsH4sl37+b65xz6z5jJsC8gFWN
	 uSGpxhlZcXpgTge2i5ngeIFEtis+E/G8rqMHRodjQD8Cdzm/EZa7geE1Se5Jfr+kjMReb
	 ZTCxgD6q8PAXCV5kmY4aqumJLpHz9TbL0O0WR9UIqam9u3L9WgGBfpLm5fLsHxn4HgYmZ
	 nHVSJUzpo8kTLtMOURdcYSVAu9Gz8SnYxpbKq4w9tBMU2gijJScaKAjrXQWfQ4YBzuaQI
	 1vBctsQ6JnZ2EAX5B6sTFhR9bhOUSXwfVDGs8B6IU9vB5TcyIxhuBVJvWOGgEj5WlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O4+rDYUn432DIHddIfbVO4OW546fNrdU/vJAqkjPYQg=;
	b=lTKn20usU+WRt+865KFLEzovsG3/kh4xRG9TWU925yh96nlH95pxo4aG6AcOTDb3c+rH
	 dZi/FcLWMA/Sk4LUpESFK7Fuotg058wK3pm7dU4tPo9V3/TDtlN209GgjwTRjkch6pb7Y
	 QV4X2dLsve7InMpCKexlCOczqvLlZq7tgbLbeZjhU1ck52h1pqHZkICa2l9hS/0w7C8Cc
	 mcV9rWweajX7lQlWClNmOD3URWucNZd/RSeF33fZb2POfEIh3SSF3HuefDD83eaCQLnku
	 yNxEO+LpgwDXgLiwMP/wcALveWv4w6B9AH7dz43P9ZYql6woNocBpapaoNG97Fg/gMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZXMssMOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F30606A31D;
	Wed, 16 Dec 2026 16:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZXMssMOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F7C1F01562;
	Wed, 16 Dec 2026 16:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438538;
	bh=O4+rDYUn432DIHddIfbVO4OW546fNrdU/vJAqkjPYQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZXMssMOBENxXBZM5H116HxDSDre034e/luEoygyRZRxbr7LxOt4i2tR0zsWLlZpch
	 /aodX2OZ8N/0Fg7rcKw0GUQwnJOipxpa2YE9zTVl17w4FY0kQS1ksjaqDYdCqMSM8N
	 Yx/aXKv6FLxa4xRkXo4CCm0gSTaMslOJqNy5Zeg0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 378/986] ext4: never fall back to buffered I/O for atomic direct writes
Date: Wed, 16 Dec 2026 15:43:57 +0100
Message-ID: <20261216145338.274173511@linuxfoundation.org>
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

From: Tal Zussman <tz2294@columbia.edu>

commit 18133865a11b834338372d0156d01856bd3ad5db upstream.

ext4_dio_write_iter() finishes a short direct write through the page
cache. ext4_buffered_write_iter() now rejects IOCB_ATOMIC, so a short
atomic write would warn and then fail with -EOPNOTSUPP, as if atomic
writes were unsupported on the inode.

This came out of a block device fix [1], where an IOCB_ATOMIC direct
write could complete short when only part of the buffer could be
pinned, with the rest going through the buffered fallback. Christoph
Hellwig noted that ext4 has the same fallback and only warns in it [2],
and John Garry agreed it should reject the write instead [3].

In contrast to the block device, nothing reaches the branch on ext4
today: iomap requires the mapping to cover the whole atomic write, a
buffer that can't be pinned in full fails in iomap before the bio is
submitted, and a failed page cache invalidation returns -EAGAIN rather
than reaching the buffered fallback. A short atomic write is therefore
a bug, and neither a short count nor -EOPNOTSUPP is a valid result for
one. Fail the write with -EIO before the fallback, keeping the WARN()
so any future bug is visible.

Link: https://lore.kernel.org/linux-block/20260828-blkdev-fixes-v2-0-32f3f40cebed@columbia.edu/ [1]
Link: https://lore.kernel.org/linux-block/20260907071217.GD934@lst.de/ [2]
Link: https://lore.kernel.org/linux-block/a7752d1e-8ec1-44d1-a266-c287c315e8ab@oracle.com/ [3]
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261012-ext4-atomic-no-fallback-v2-2-c4b30c60e500@columbia.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/file.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -620,11 +620,12 @@ out:
 		loff_t endbyte;
 
 		/*
-		 * There is no support for atomic writes on buffered-io yet,
-		 * we should never fallback to buffered-io for DIO atomic
-		 * writes.
+		 * Buffered I/O provides no torn-write protection, so never
+		 * finish an atomic write through the page cache. iomap must
+		 * not return a short atomic write, so treat one as a bug.
 		 */
-		WARN_ON_ONCE(iocb->ki_flags & IOCB_ATOMIC);
+		if (WARN_ON_ONCE(iocb->ki_flags & IOCB_ATOMIC))
+			return -EIO;
 
 		offset = iocb->ki_pos;
 		err = ext4_buffered_write_iter(iocb, from);


