Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914579;
	b=DoubpMP7o0fq9XWd/3ab3MYGC1RKqbpwkB1r16jEaAIACzkGs1EE6AbH32mv303Jgxlm
	 hPa8N+n2CY4+D58nLuZTvhc5NxE55HgQUpDOJ7TC4u9W1Qh/XYUoD4nF8F8K0tHiG9PRw
	 9Yt0a/JSnzL88o7Yr/ufiTyiHlBdJ3doiXKRNtXGpnK5YTW2v7TM4ShcKh5FJcxytLjSw
	 h0bjX7nupgcxR8mA00GILfbBseazHqL/gOeoPquH8Yv7tYA5nlqppPPRL79up2WXLtu/X
	 y9gnV4eqRarzhKK45Vy1Mnkt35Jev36XGxZhLOr7q2jVAMMcX7KgtxCwPSvNfeb4Sdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z36Pbmh+j31Ch4XborUuaLjm+Nx5F28RxraKyOHMDds=;
	b=Uql34ztcU8gubXR7p+yWw2rlCUh/sO90wNYK1svJTkdLbLT3uJ0CnhzSVWriE8aLhBFB
	 PXV4BFiDhySY0oDCVlV4aatjnb2Fmhsb50F9Qs7RbNlRZ1vtW3T7KTVCumkiRCFDVA/Jj
	 q7qCCpJfuZWVx8ipflVzKiYCtnWC+0djhDVxVFuhssvEp+nFfHfe53JgmdF8865+WCbys
	 cUwKUghTN1nZuZ1yEogLkLfxZNJE5Gsh9DiRfiTsOuCEqffuIZRe5CgO1vPmt+NlZ+h30
	 anD7B/5pPxJes93u3LQXpetlik1Vg7FOY1W6LTB+vIUul2I57V71rpwUbjKFWUJthTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kw+keZ57;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC89606A32E;
	Thu, 10 Dec 2026 14:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kw+keZ57
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24FAA1F00A10;
	Thu, 10 Dec 2026 14:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914579;
	bh=z36Pbmh+j31Ch4XborUuaLjm+Nx5F28RxraKyOHMDds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kw+keZ57rJmxN/4sgQlXACpkxZKMs+mDKayg78FK6A6kzjXYwMLlLZbZdc/MQChvs
	 DknMndZ0ASlG8jZ+W1998NGJsBqNe6pmfn8aLv7wKS1WnmLEKinwib0mSxLbvqHi6X
	 bshAIlN0eX/7yDNOOf2I7SmvKTwYWj3SOtgqccUI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Barret Rhoden <brho@google.com>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 319/592] 9p: treat read return values of 0 as EOF
Date: Thu, 10 Dec 2026 14:36:30 +0100
Message-ID: <20261210134040.509824789@linuxfoundation.org>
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

From: Barret Rhoden <brho@google.com>

[ Upstream commit a3a6212c7d67baebebd0e4c2cf2ae1b75eb9231e ]

If your 9p server shares a synthetic file system such as sysfs, the file
size from stat often disagrees with the actual file size.

Treat non-error reads of 0 as EOF, except in the case where the request
was for 0 bytes.

Tested:
	git@github.com:hugelgupf/p9.git, served "/" on 10.0.2.2

	bash-5.3# mount -t 9p -o trans=tcp,port=12345,cache=none 10.0.2.2 /tmp/foo
	bash-5.3# cat /tmp/foo/sys/devices/system/cpu/online
	0-47

Fixes: eb497943fa21 ("9p: Convert to using the netfs helper lib to do reads and caching")
Signed-off-by: Barret Rhoden <brho@google.com>
Message-ID: <20260702090941.1298188-1-brho@google.com>
Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>
[ sashal: Adapted the EOF check to this tree's simpler v9fs_issue_read(), which has int total, err; and no readlink or MADE_PROGRESS code, so only the to_read capture and the HIT_EOF set were added. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/9p/vfs_addr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/9p/vfs_addr.c b/fs/9p/vfs_addr.c
index b346d4f3eb9db..264d1a0b29e94 100644
--- a/fs/9p/vfs_addr.c
+++ b/fs/9p/vfs_addr.c
@@ -82,6 +82,7 @@ static void v9fs_issue_read(struct netfs_io_subrequest *subreq)
 	struct p9_fid *fid = rreq->netfs_priv;
 	unsigned long long pos = subreq->start + subreq->transferred;
 	int total, err;
+	size_t to_read = iov_iter_count(&subreq->io_iter);
 
 	total = p9_client_read(fid, pos, &subreq->io_iter, &err);
 
@@ -91,6 +92,8 @@ static void v9fs_issue_read(struct netfs_io_subrequest *subreq)
 		__set_bit(NETFS_SREQ_CLEAR_TAIL, &subreq->flags);
 	if (pos + total >= i_size_read(rreq->inode))
 		__set_bit(NETFS_SREQ_HIT_EOF, &subreq->flags);
+	if (!err && !total && to_read)
+		__set_bit(NETFS_SREQ_HIT_EOF, &subreq->flags);
 
 	if (!err)
 		subreq->transferred += total;
-- 
2.53.0



