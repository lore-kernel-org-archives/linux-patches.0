Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914675;
	b=Zbv/BYI7m9Qm2BDlQh5zZMRvOqIPjVifxWhWtFurZjx7SWRc1Y1oVz6pYQ+BiaG6fO+p
	 jVzxwyOJ1wFEHmwFRS7hCLJuoZlxx4xsROTnOoYUmtX7DOveL2dhR5HE5NPhIuW71ZCH1
	 n9yM00hXVwLUITQYXdpyUw/sIVjdoDAxo9c0VT9f2XkjM4HuahcU2AuXcAXQjjDzSk4vz
	 80p7KaW4BH6pC7tXCt1QnztPBL9YUefWlsLRmQrp6nOnYYuPqUqNUxmQKKHiaBCMork/X
	 knJYG2e7wOuYV20Eb274EK9JxfNIfckriQOA2OXhev97VhWgXrxQqNqwptUGmvm5+aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j3/A4yaNNqM+/wj9V6l5wAWUx2c8+UymrlgZWHFRELc=;
	b=Y9dC+8hUWxZbRZ9C675o/ymec3+YRqa9/T1jKtV6TpAOzvZCO5DqfNWdqiRI5uyW6hI1
	 LHaVojAJJvFKx91JhkTc2Yq943PTc6lRDaJudUTj0sY5EbozN+UENnggPjiP26y7NIU+k
	 qwGM65I4sLCKn1HzdAYmKPYcp8CNwsD8EbcZD7Pgn4M9uBv+seWx5bnWkI+KixB2NP3Ya
	 mBj0TMpFKvF7mRaiG1iECrUxlx9SS1EX8EytS7AFTDcb902vblR/H5+1Ntb/+UpSgyJYC
	 8ZOxyqpVv3Pl11KHBjUJB73Rp3pwAcpPKps3078lmjlTXg7zqGePOoWEdSdKE/Dir1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CGPe/3ju";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D72606A330;
	Thu, 10 Dec 2026 14:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CGPe/3ju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C121F00A17;
	Thu, 10 Dec 2026 14:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914674;
	bh=j3/A4yaNNqM+/wj9V6l5wAWUx2c8+UymrlgZWHFRELc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CGPe/3ju8PHe24wd8XCuQRurCopLH6lfrxWrhe25AN/SNIzV5NQyljefFAkC57FgZ
	 p/iCOEozqekG0U3WNaK+3yVYMtb3ZrSQAyc/Ncd7puTJOb2c8n5cun6pB7+kVRrBX1
	 HHPX+MCFsAd33HGlUrPpbfGBQvgvFj/aBiY+6nS0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 314/592] lib/buildid: Check the file type before __kernel_read()
Date: Thu, 10 Dec 2026 14:36:25 +0100
Message-ID: <20261210134040.389887262@linuxfoundation.org>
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



