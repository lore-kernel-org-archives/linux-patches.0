Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911289;
	b=KF2glsYDlocWlFtxUeTUgJvAWySf6Q9SkoBUc6OCKeFjyNMIgTKJhRIHq5rUlky409bj
	 2K0TM18hse6xSqQT3kGiBny91E84erExZf27szSu31N8M8FoLGMk7p4dr1xl7s6l6xQF1
	 uh2NAnp7/VIrFDjonwEs25P5ixSmYRgWNotuhyjbRU6sU7qWY7xSDhvtaSS/TVwZZEKe7
	 Lawq3P098chYhd6IC0RMEI/TPHNS6T+EN6BO5QlKymC1eWq4oJBYv0T/fvyIG4UNWO3R+
	 mKQ4A5R015AKGM7zPaXnPs2nSeDA7EAFZd0H+cKIak4KkDE398GCKb87RphhEelc1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x1XzD2b2kZ/Drt2o+N/dWkBH9wS1VU33eM6giPCQ+rM=;
	b=H6RecXQm6t5hLUJWm7G66ldBijMAw713zX6DXsQTUtWRDXOgGyKS+C8SKQMD2ZVHYML4
	 gJDtc20e1yb4hltyIMxNX7GuB6o9xZy2+aS61aZJ8WygjVykCfg6mzTkmUKKx6unnQpNy
	 SsA1TXPTzCS7c3zq4IEpqyxA3TczJXkcgAfc97nxrDgsJv0tNuMtjWRiQpOifArKssBpe
	 P7mtP3cx+/MEA39rieCcjtFo5VfRiO+V2tlsIjYTxuEXr1DyzgUyMoekAi6iPKsDpw9yA
	 FRaEjE6+q8d6it1UaBLzmoOVbPe2M/+Jr7Ay1N+EzyaNNwsvjDqBY6NBY1Qkr9smlWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGkA8Y7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D46606A31A;
	Thu, 10 Dec 2026 14:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGkA8Y7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC02E1F0092B;
	Thu, 10 Dec 2026 14:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911289;
	bh=x1XzD2b2kZ/Drt2o+N/dWkBH9wS1VU33eM6giPCQ+rM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bGkA8Y7teCmEoy/gFovEdBtrgNsMk1tTrb7yAfd3qgCvetf46FEGtfv9M66X8Kguh
	 YyV5MxzrNt1uw+jGjjddO95rv/dCm+DxJbxxR6oUKvuWNd4xv12QX5rYR6Jr1h4pDn
	 Io1uT2KrzUPMXcJp+B9KhsqWF3z2ks/KwNmMOFJQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 364/509] lib/buildid: Check the file type before __kernel_read()
Date: Thu, 10 Dec 2026 14:38:31 +0100
Message-ID: <20261210134032.996346179@linuxfoundation.org>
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
index 22bbac1ee02f4..6ce7745507342 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -99,8 +99,15 @@ const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 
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



