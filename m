Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381995;
	b=xY3h5qj/3ZMXtngsT828Y5cPf3uVB8AXyWVGvwuiHSz27SCdNBI9MKW5nqpWNbtg0LNE
	 c2MgjiGEgPwq24iqMc9CHP+aXjuawKpp49mRNoufj/MBDZvGeftCadOTDbHdmHJhWKKXI
	 0kd2r8QZCBCmR6e5wFl0qQwRi0LmYKzCKNeSyMJqgWRdLH7m5EwsxaJ9W8TMU3T4ekX0E
	 kPqwZ7cfF8G6iBrpYYpxynqvCXipuOMRA14Ec/ejv3ePa0UlXHMgbvZT3wDExcAqKHc1d
	 U+HLtUtdHI8ap2MsyrfDSawHt7BTh+rfW1XrpuOyo3pGW64SJotGwx9t90rytedNu+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7gIkpLD/DnRczhJK4eTiICg71JQSw04br9S9Yrdh59A=;
	b=UnCqLiKCdfFLlixo2lENNhvIRkcNBiEIllnCvtpODqtJwz8nWjbL8N6odkBguihww07z
	 CjMZygfzjNfzIYhpJ01e93ays5Iabbh0UlTW08JkEtS12UE2957fkauVIX0R/EPjOWm/l
	 FxeNV4yo4AIcD7f192sbxfhYkCOqPJVttYiJB9NjrlLNumRWGlrALXK+EwnfhF3dAr1KO
	 S1oxHTwprSRjRZKiFFyO9fLB4ZrByfK88tUueO2BVSJfswYOSGciPe92Hcc/LNsLG4gZ7
	 d9S3WBQ7i+noU9Y2wEpmK3GI7D1/DXSHHPIYEKnRP13JSFhfpEIQyv1ilbGmjuRnnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e909ospL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7D7606A337;
	Fri,  4 Dec 2026 10:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e909ospL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265961F00897;
	Fri,  4 Dec 2026 10:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381995;
	bh=7gIkpLD/DnRczhJK4eTiICg71JQSw04br9S9Yrdh59A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e909ospLuf+Q5TxOVIIUBoG9I5f0jpH8Cr69iR0+MXFOx3AS4NyFgsPARs/7Nzl/R
	 PDD1f08Apo/vuDH8F6FjMRxh2GiObVCbF+AE44gIanpMjCen3EHvS5XKZGI23UHRm8
	 eLMjSmBxIA0NSbh2kH43vaLgpIAcGIlhin9jBO38=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 262/703] btrfs: fix incorrect task accounting on error during io_uring read
Date: Fri,  4 Dec 2026 19:02:41 +0900
Message-ID: <20261204100634.759246730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 42de7db475fe895d97934b73a06527a2e4912d93 ]

We are passing 'ret' to add_rchar() under the 'out' label, which is meant
to take a byte count for accounting, however if we got an error we pass
it to add_rchar() too, which is just wrong. Fix thing by passing 'ret'
only when it's not an error.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Link: https://sashiko.dev/#/bug/linux-beb0369e-eb47-41d3-86c1-e79cdc2de157
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 8d3882e296552..46dbac91b5576 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4707,7 +4707,8 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 	btrfs_inode_unlock(inode, BTRFS_ILOCK_SHARED);
 
 	io_uring_cmd_done(cmd, ret, IO_URING_CMD_TASK_WORK_ISSUE_FLAGS);
-	add_rchar(current, ret);
+	if (ret > 0)
+		add_rchar(current, ret);
 
 	for (index = 0; index < priv->nr_pages; index++)
 		__free_page(priv->pages[index]);
-- 
2.53.0



