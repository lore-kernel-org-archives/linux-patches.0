Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383513;
	b=g6V73XYO297h9lqz7ENkGDbrDOBbJ2u7JBA9UAwx5KUfHBRVHlQzudX3y8WB/ML7MHOb
	 MsO/f40vBTko9VYPaZ9F0o7k41+rU+QG9nXytvt+OCfIrorSFdrK8S9/tY8CHS51Sv60y
	 JOES7BYGzOMV8CzyzR7ugYZWAFvHuxMmAMlI7rF+NIdxZRC9L9ueYdcC7xJmxptqZLUSu
	 dVw0guDCjXYhcBTyvA0pHIX3XFJctus0ZnUaBvuhVogcaJbp9DbDViszyAjqpbiQn9b/d
	 cx4eIFBlCCn5weXo+zqLRLGG9mDFsRDOo6vCRquJSkj7OC6MLOz7pTi3bRcifTMmahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xOrD8ni5x/av+fHxzipWodFryPHT/fmsCNbvScFd43M=;
	b=yLbR2fUu+0EW4zTe3vNBlzs9mQckIgAzAei1GCsx/aGNw/VPENleiIio4yPMdNSVSoST
	 hwYko5gK9Bsfuq0uLx8lQltElxCK0czMrwkhfgYyD3rGC1G2L+6LkwAp0zFNRHQXZGXw6
	 3JNX9EkZ7EYlv3XWSRIsk1l4UiBsPjEIihtglcr5I8nEVpJgnnah1u6/yPle78IYFyGy3
	 QcdRy5adfuWTRYxgoExW+VZvmH9wb7Kg/wnmY0lzMBWQiZPjuC05kV8XlHZY1984xG+vZ
	 btLzlU+qz2oT1XkaF+SWsAZ2/Uxr7RBrE9Epsfdv65ds5rfBat1WR7sKXJQbsiV3Y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JWmMqZyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774AB606A322;
	Fri,  4 Dec 2026 11:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JWmMqZyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F971F00897;
	Fri,  4 Dec 2026 11:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383513;
	bh=xOrD8ni5x/av+fHxzipWodFryPHT/fmsCNbvScFd43M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JWmMqZyq4nlgyasgbvMI5u6Qwuc5DQ1FqUPWbvtzR44KkDJ+cCU4WL1kMtKFHjNaA
	 O/H0x+SWVr7xb3zIayXxMuZzDDkjvMX9pebuhpWj3d1nlu/7lqipoN9IDktnw4pJxj
	 vmxSDTz9Fdwdf+1rYSUGH7QFBcldjZLcFaJ2UCPM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 254/555] btrfs: pass struct btrfs_inode to btrfs_double_mmap_lock()
Date: Fri,  4 Dec 2026 19:04:57 +0900
Message-ID: <20261204100618.819847044@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: David Sterba <dsterba@suse.com>

[ Upstream commit 0061ba125b25d29cd62d55c3499087b7a019a849 ]

Pass a struct btrfs_inode to btrfs_double_mmap_lock() as it's an
internal interface, allowing to remove some use of BTRFS_I.

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: ad4bb983915d ("btrfs: fix race between concurrent sync direct IO writes")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/reflink.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 74aa18155edd8..233a5df967a40 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -672,12 +672,12 @@ static int btrfs_clone(struct inode *src, struct inode *inode,
 	return ret;
 }
 
-static void btrfs_double_mmap_lock(struct inode *inode1, struct inode *inode2)
+static void btrfs_double_mmap_lock(struct btrfs_inode *inode1, struct btrfs_inode *inode2)
 {
 	if (inode1 < inode2)
 		swap(inode1, inode2);
-	down_write(&BTRFS_I(inode1)->i_mmap_lock);
-	down_write_nested(&BTRFS_I(inode2)->i_mmap_lock, SINGLE_DEPTH_NESTING);
+	down_write(&inode1->i_mmap_lock);
+	down_write_nested(&inode2->i_mmap_lock, SINGLE_DEPTH_NESTING);
 }
 
 static void btrfs_double_mmap_unlock(struct inode *inode1, struct inode *inode2)
@@ -930,7 +930,7 @@ loff_t btrfs_remap_file_range(struct file *src_file, loff_t off,
 		btrfs_inode_lock(BTRFS_I(src_inode), BTRFS_ILOCK_MMAP);
 	} else {
 		lock_two_nondirectories(src_inode, dst_inode);
-		btrfs_double_mmap_lock(src_inode, dst_inode);
+		btrfs_double_mmap_lock(BTRFS_I(src_inode), BTRFS_I(dst_inode));
 	}
 
 	ret = btrfs_remap_file_range_prep(src_file, off, dst_file, destoff,
-- 
2.53.0



