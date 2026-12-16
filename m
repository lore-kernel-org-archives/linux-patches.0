Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434670;
	b=JkGjMjwRCwugb7POjnjIp3NiMIpamW7xgdpvkMgheLppNr//rJ0Ki6mrgfyOYzmvgxwu
	 5+9Y7Kcx+RV3B9Z43gtbstc43NZZgFDDLlC4zodTVSdh5mhbfbhpGEypB4JEiQpsknySC
	 E+r8ZFd2jyB+th32MLLIYo1e5D/SehRZY5H8BURy2SY+Etg+wsYx0M4L2x+cwKbvZD//9
	 PL8bAdP9wDIsXzdvZ79Hes52QrA6VqneMzHoH9ka5HqRWuk1Mr+KCZ8TBu+cu0qaNEkMD
	 C/G9ewXqXgrQOK//aqeF6vVvGB+nxoAnrqO8uoTXoyk36+/Ue3Pxuq4+iHdQPap91sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PhgVneM3XBmrGDkjvAIbGRyf45cHZHZNrz72vuUlNBI=;
	b=jPQ5qM60XQVv67fgDXSFGEHW0hAFiD/aMdAZUkTS0KbcCrvjsvFj+U2bdDC9/SofVTDa
	 LndmFRxb+54IVuDhpCv8/CbFCbMh+Sc0oCJ/YvdXSEWyKCmQ0QX/ZWMq1X/qBavnwEJwN
	 4WNaecPYFt4UwdK/GE3/e13nJxN/WGjRGbIu4xUYuhnuh0gMFRFJisE0XwcNTOVNsvD+w
	 UUW+xUN+YOcSPgr1yK9OPPNgOyzmjJlxPSADUvuaRjpoyat3RflkquVH9nydAenVU7lo3
	 vr+k8naWTRahAS7gBq0FuhAyg54ojlcZ+rtYczqBqkKZ1FUIMN/8WoS8+LwLRUJKz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cyc44lIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFD5606A33A;
	Wed, 16 Dec 2026 15:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cyc44lIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81DF1F00936;
	Wed, 16 Dec 2026 15:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434670;
	bh=PhgVneM3XBmrGDkjvAIbGRyf45cHZHZNrz72vuUlNBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cyc44lIemcivRfbsUaQ9a5HEyJPFI9F0Uey9JUPx7OqObIvFO/x5t0WftxxKr8LAY
	 mInM6S3AH4MQnlp2RT3XtlFFKHxwH2q84SuyQn5reYsrh9myrMxPSp6gdMRYOxKM7c
	 53pkDwMk/oprpIxNY2X5xg0cUIHy1+/8XnuuLsD0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0427/1124] ext4: never fall back to buffered I/O for atomic direct writes
Date: Wed, 16 Dec 2026 15:42:48 +0100
Message-ID: <20261216145353.105799720@linuxfoundation.org>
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
@@ -681,11 +681,12 @@ out:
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


