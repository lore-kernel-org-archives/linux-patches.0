Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912522;
	b=EriD1jDJ4aIohNX3wTSCPP0JnYkcVnqybaZA4xu9SgLx9KL5yYoCB8zlS3twbXMvPYu5
	 cMim2Vr85+2MYcCq88Z3AKBkGbl2P1rt/+nig4VFRP9abUeQ7bBJh4bREuwmLV0uzczkq
	 8wIge7XydMeI4OmgVbmpEg0nJSOA3vOxPs3s4Z1NPpg8pngpyzq/gDDvOkJEhLpkH8N0a
	 4S5JWyL+rLHiuxzcH2s7+s+0GD1e+uPxLMemV2bxOOmKLqMq1G2ostjbLH5C4pCSEkBDJ
	 Y2ORnZrvRcDFzix74Nl1s2Rg+n55o/jZaPx7bnt70nN4hIaBIEKHQVYCxqBccsL5iAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fywy8DqSWFojaMHOT5dr4lT4PxgrvDJNrgqsUtAxM2M=;
	b=lHrElylmSiKzvLBKRK5M3A+FvYiY+QN/rlizg+AOg7bFJ0LhTmUZ5GJTYIJNq4CE8pKT
	 vhHj/LES4b2K9OiCnD4poJCEjaMzM9tIjZidUGHZvdAKw5ZaAGSjZPAfbcRHUbK7JMMXl
	 f1BS4g4UMt/Y3d1RqfQDGd6cHwnBP7pPl6DENdYwUeHs9n22j5T9gKA/DJ22eSMXXy5tE
	 xY9LcdD8HqkU8AOLAdjVTpKmM1SM3b8yDbjq3jlvAwKqqFRRlAA0GaS0DeeKgnlivZwGS
	 I25mjgvQ/l0pKJvRJ8NChUs4p1TNo8zWiOpAa7WcKu5t0yLzQOAAgiJoMM0NqTobQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hDNa0DhA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C60D606A699;
	Thu, 10 Dec 2026 14:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hDNa0DhA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9711F00A12;
	Thu, 10 Dec 2026 14:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912521;
	bh=fywy8DqSWFojaMHOT5dr4lT4PxgrvDJNrgqsUtAxM2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hDNa0DhA+k/cznh58M+UI4sALorVYRQvcOolF7+bCD86FpWhkUW6J3pfJmrSYaXiC
	 f+FrP9flQi8pYIwVAX23PGpY8k17mrff6Z5T2p9eqnlLGMGleKc9AzZV+iGYpKsS+H
	 m0xR597EJ3YkBzI7AKdxCND7mbrcRfsevFJi9njM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 314/588] lib/buildid: Check the file type before __kernel_read()
Date: Thu, 10 Dec 2026 14:36:26 +0100
Message-ID: <20261210134040.090109485@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 03b36597131397fc5db78306b3fae5e7513b0cfc ]

freader_fetch() consumes a TCP socket's data, or blocks until data arrives,
when a sleepable caller fetches the build ID of a VMA that maps the socket.

In sleepable context freader_fetch() reads with __kernel_read(), which
calls the ->read_iter() of whatever file the caller passes, and nothing
checks the file type. mmap() of a TCP socket gives a VMA whose vm_file
is the socket, and the ->read_iter() of a socket is recvmsg():

    do_procmap_query() or bpf_get_stack_sleepable()
      build_id_parse_file(vma->vm_file)
        freader_fetch(r, 0, 18)
          __kernel_read()
            sock_read_iter()
              sock_recvmsg()  /* no MSG_PEEK, blocks unless O_NONBLOCK */

The fix used here is to fail a sleepable fetch unless the file is a
regular file or a block device.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20261203163126.48697-4-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/buildid.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 59f7deb21b1e7..c8b937da924a7 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -118,8 +118,15 @@ static const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 
 	/* use __kernel_read() for sleepable context */
 	if (r->may_fault) {
+		umode_t mode = file_inode(r->file)->i_mode;
 		ssize_t ret;
 
+		/* ->read_iter() of a stream waits for a peer and consumes data */
+		if (!S_ISREG(mode) && !S_ISBLK(mode)) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		/* __kernel_read() warns if the file is not open for reading */
 		if (!(r->file->f_mode & FMODE_READ)) {
 			r->err = -EINVAL;
-- 
2.53.0



