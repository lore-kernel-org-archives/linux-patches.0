Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910706;
	b=3sjSZ+vYUb3SlmS6YOsbHmDQdfygDRacer00gmecCU5d/hdKRlYMRb+55pZ4IEHlFvsx
	 ZU/phdCV0gINt3gC4vD8Tq6kfflyWI2z9biCGzd1lW//PWyRAzIsm0NXMWbeo1146iKI9
	 dDJ2FFQvTbzyHtOmqXbNt4sgzkiJdE0nsCA5GmuwwlClMnpTHJfyYB3pf5eyoFadX8vFR
	 crqYQs4MMLVWahfTj8fZPA2gc/nckIBY+q2wde8DScBkpN9GCSYITzA2Mpkth4rBHMksR
	 K/q0Lvy4jUMxMIVZ34Js2hQml3owbgyPs6MQ8+grTufW/ssP63ZbWVov/+OqOhzMbSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5v/+y8LyAHxwhL09D5MUy2OTj48QdI66ZVKbz47KbcQ=;
	b=U2sC8GhDhYg/zFSOX6F85q0uIQKeZ11kKVIXUf+0D4BchB4OjPYErrZHHqdb2SERZ0Vg
	 6xn0qIB6bQAG9Ng87rTEYQUFnefSX6ikgaZ9phuNeTPmw9Cxtrac8jRQHMciONXg+Hwvq
	 CLSCVQDCaeDmtDCS7ksZ1Cr/vTbZmO9EPb6Kq6Xp2mnWVAv3WvRB5mLFsEn7io6BoAe3z
	 U/zrdKlGgPqd4n3N9fKySEMYd8MyFI/ZcKD0RFtf/q+3YVZO2HqOuxlAs2DShO5c1XfGc
	 DGd1CX9RIpbB7fX1RVlC9DvigWDTWkLBBcAXD8a38FqLNvDSqN4AjQVYWMuyHGdczWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WcgnnmQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5301A606A32E;
	Thu, 10 Dec 2026 13:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WcgnnmQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FE01F00936;
	Thu, 10 Dec 2026 13:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910706;
	bh=5v/+y8LyAHxwhL09D5MUy2OTj48QdI66ZVKbz47KbcQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WcgnnmQFB5lI953MrK3eSkE7XDqNtMzCw9OWdsLzYZTYmsy/CQ8QFELPYPNqvJxk5
	 pPaf7K8QZt89LuCnFdab47sGp8YLZ9W3cUZ+AAVfoseGjCmjYYWnEgtVFCj/vGHENq
	 Er8J/NLt37mshQvmoP+5nlkgHMKsUzLkWp4MI50I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 209/509] btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
Date: Thu, 10 Dec 2026 14:35:56 +0100
Message-ID: <20261210134028.910765838@linuxfoundation.org>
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

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 0dc26e19f41e292fb97b171e4e93ff112a1e3ab6 ]

[BUG]
If btrfs_get_root_ref() is given a preallocated anon_dev and loses the
race to insert the new root, the preallocated ID is freed twice.

[CAUSE]
The offending call trace looks like the following:

 btrfs_get_root_ref(*anon_dev = X)
 |- btrfs_init_fs_root()
 |  \- root->anon_dev = X
 |- btrfs_insert_fs_root() returns -EEXIST
 |- btrfs_put_root(root)
 |  \- free_anon_bdev(root->anon_dev)
 |     ^^^ ID X is freed here.
 |
 \- again:
    \- btrfs_lookup_fs_root() finds the existing root
       \- free_anon_bdev(*anon_dev)
          ^^^ ID X is freed again.

[FIX]
Clear root->anon_dev before putting the unpublished root, the same as
the fail: label does, so the ID stays owned by the caller.

The next retry either got the existing root and free the anon_dev, or
win the race (the root is removed by someone else) and reuse the
preallocated anon_dev.

Assisted-by: LLM (exposing the bug)
Fixes: 2dfb1e43f57d ("btrfs: preallocate anon block device at first phase of snapshot creation")
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/disk-io.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index b7cb097f3679a..9d92f105b215e 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1367,6 +1367,12 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
 	ret = btrfs_insert_fs_root(fs_info, root);
 	if (ret) {
 		if (ret == -EEXIST) {
+			/*
+			 * The preallocated anon_dev is still owned by the
+			 * caller, don't let btrfs_put_root() free it.
+			 */
+			if (anon_dev && *anon_dev)
+				root->anon_dev = 0;
 			btrfs_put_root(root);
 			goto again;
 		}
-- 
2.53.0



