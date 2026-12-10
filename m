Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910575;
	b=bUPrcK1oYE+MR9ybxSvRr9SeFD2iGTd1nWXnZz4FhN4bmq7xclWtuWWwU/hoQpXAszlG
	 Ct3lSKyuZv3gkfQV/pgflGjFbQUolm9pZ1GlxdPs2A72NSKy3IHF3eZcPtrP01/HdYcKl
	 uwtJui1Zs83gT2IdJmTONgLcjM762cgFrXVCNHC9amZcjWLsVxzCEx8FDbdN07baqawww
	 1b3EFaKlQxNMEQ1NviXbNC75BmfPAe2IFAcDFuuZB6berOH2S7Fw6mMoFGPxYThPWVDiI
	 f8OxS2CXL9TgM7jdsLn1mZ2O0h0mtebNp8z68TKsbkoFcgjB07yfS/9bIK0MjA9G0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Npj+lcJUFMzzN9EgsRYoJyisXsrz6jeR8cNnX0n/4vU=;
	b=uNCntZq+HwHfVVZJqf90BAPl+BZRWUJytr4xHLovC0nk+3d3TMynuGg9BoWk04+mxBH/
	 IX3WwgfrDMVEKu0xTLrdj3pEJW8d1q9j8xUmFz6U6ryLw0rz38ou28zpzBxbqijpbnoOq
	 BNfI4b236X4jK+DErw1LrvsKZwnUf8G9hE7yo/ZqvxCTZo0LwzO1Ad2P8KmOeW0cATC+E
	 bvz+pnP9XTmyjp9BYm5ib0LCqmb/GCkxGZ6Kt+jTW3cjHtKF9lbzgzHeqcA6tnBOQQGmx
	 +FsZj0xTLrssTK5Zl46EFg1AWi58GN8q3+HCzO4Ks84wPBVBX0qrs45ZzpAbIZHNJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yVHdT0KI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D5D606A31A;
	Thu, 10 Dec 2026 13:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yVHdT0KI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625521F00936;
	Thu, 10 Dec 2026 13:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910574;
	bh=Npj+lcJUFMzzN9EgsRYoJyisXsrz6jeR8cNnX0n/4vU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yVHdT0KIbxDnM4dN7l3m/fmlxITWhZuhalQDPxCbfZ0C3so/D7PMXxbh7TJiF60K/
	 KejMJClqpFh198ZBcKpag0xpe3v+VaS64KHmYYw3Euh8pKar+u6851nad5GGl5GGUa
	 Z+YU52oFevayJw3SIbetJSCpug1EXqz98yYxEeKE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shashank Mohan Jain <jain.sm@gmail.com>,
	Brian Foster <bfoster@redhat.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 123/509] iomap: fix offset truncation in iomap_fill_dirty_folios() on 32-bit
Date: Thu, 10 Dec 2026 14:34:30 +0100
Message-ID: <20261210134026.629235008@linuxfoundation.org>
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

From: Shashank Mohan Jain <jain.sm@gmail.com>

commit 8b1737750979339165398897c3a805864ead5fda upstream.

iomap_fill_dirty_folios() turns the page index at which the dirty
folio lookup ended into the file offset it returns to the caller:

	*start = (pstart << PAGE_SHIFT);

pstart is a pgoff_t. On a 32-bit kernel the shift is done in 32 bits
and the upper bits are lost for every offset at or above 4 GiB.

XFS uses the returned offset in xfs_buffered_write_iomap_begin() to
trim an unwritten mapping to the range covered by the lookup. With the
truncated offset the end of that range is below its start and
xfs_trim_extent() leaves a mapping of zero length. iomap_iter_done()
warns about it,

  WARNING: fs/iomap/iter.c:38 at iomap_iter+0x33c/0x36c
  WARNING: fs/iomap/iter.c:39 at iomap_iter+0x34c/0x36c

and iomap_zero_range() does not terminate: a mapping of zero length is
what the iterator takes for the start of an iteration, so it asks for
the next mapping again and again without checking how much of the
range is left.

On i386 with XFS (4k blocks) this is enough to trigger it:

	fd = open("f", O_RDWR | O_CREAT, 0644);
	fallocate(fd, 0, 5ULL << 30, 1 << 20);
	ftruncate(fd, (5ULL << 30) + 1000);

ftruncate() never returns. The task spins in iomap_zero_range() with
the inode locked and does not react to SIGKILL. A write behind an
unaligned EOF which is in an unwritten block above 4 GiB fails with
EFSCORRUPTED instead, after "XFS (vda): Access to block zero in inode
132 start_block: 0 start_off: 140002 blkcnt: 0 extent-state: 0":

	fallocate(fd, 0, 5ULL << 30, 1000);
	pwrite(fd, buf, 100, (5ULL << 30) + 8192);

The same calls work below 4 GiB, and v6.19 behaves like v7.3-rc6.

Cast the page index to loff_t before the shift.

Tested with an i386 kernel in qemu and XFS on a virtio disk: the two
sequences above hang and fail without this change and succeed with
it.

Fixes: 395ed1ef0012 ("iomap: optional zero range dirty folio processing")
Cc: stable@vger.kernel.org
Signed-off-by: Shashank Mohan Jain <jain.sm@gmail.com>
Link: https://patch.msgid.link/20261117164756.97065-1-jain.sm@gmail.com
Reviewed-by: Brian Foster <bfoster@redhat.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/iomap/buffered-io.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1731,7 +1731,7 @@ iomap_fill_dirty_folios(
 	}
 
 	count = filemap_get_folios_dirty(mapping, &pstart, pend, iter->fbatch);
-	*start = (pstart << PAGE_SHIFT);
+	*start = (loff_t)pstart << PAGE_SHIFT;
 	*iomap_flags |= IOMAP_F_FOLIO_BATCH;
 	return count;
 }


