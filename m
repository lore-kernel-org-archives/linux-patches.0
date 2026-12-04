Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387553;
	b=zd1zdZ6IRS4WsNtSaRD80xcwpb9XY0/crS2Llyh70YxEdGmqiTDrFw3IZVN8IrF6XsOv
	 ioPQWiAshne+ojy2FdoEoLZDoNAOjtYkMO9pmGDaNWQsE5lr05JEs9W5hxGvfVaCMjBkE
	 5h5AvF95dNzD9+hZj/RZlMFncwsF5UrQNGCCAIXO4VkQAIACdKpmoXgjiGXsjsnDgf24q
	 zbZgF7fjFYMyvdhsi+4LtVjz/EufwLygPvG2MVdCE14WoMizi19cSU7fwL3VVZSNAHdNL
	 LNmOqunb/QT2E5CFy0FiC0Ti+5JYomHHlLiRhNZ8WeT2kY2/eVmjHROpmSho6ung9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4E+VWqBRtxMC4UCaViWkqnBT5Z+KF6CaMPJG0oYsDIY=;
	b=VJ2PuZKrFMRP1+AOODC1MGjbl67xOENIEmZ21Dhis9jOPoLfqWzy3rIhOn9yuhQ+qpmV
	 BuDRiKx7mkcBHqEXVUa+3N0gnSThZtP8HPinsUe/cjQcyPapYRXcnGWF6j6MBQUg6G2OT
	 46UOnOoIpoW1j7DPA81fwO9v6eRZ8g0cSI3Zj/OIPL1cPaMrJ6a5LJt1S+DWLE9trU9lG
	 +S8dY1SRDDNXLyAwI/89NiWxGgHaNzQIXeg2BxZgHtP9KBx3mdV8cpDcLZD2H+H3HnE3Q
	 uyS8r+4VCm+63p5TYg0de7rYbjElIj55eS8zd100SRR/TqVx2QhH/a7rCLl5hTs7oFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EdBBXj9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1496606A322;
	Fri,  4 Dec 2026 12:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EdBBXj9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C691F000C2;
	Fri,  4 Dec 2026 12:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387552;
	bh=4E+VWqBRtxMC4UCaViWkqnBT5Z+KF6CaMPJG0oYsDIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EdBBXj9lOBtAxyoBUOHCAb/bXiAL1QAqy76+ya5s059EIx5q9ZAyJB1gBp/uDsh1r
	 E70PdNL8KFsQZIRsePt4dcdWEKkb+ZFyxB4XJFh7EH6DikLcoYcvpfslUdZRu60kW/
	 SEkLwU/uMlWZXZxMnsb1Qrjgxi0PqBc6ZjRWmHx8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0276/1059] fs/ntfs3: update ctime only on successful setxattr
Date: Fri,  4 Dec 2026 18:56:47 +0900
Message-ID: <20261204100651.422620228@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Baolin Liu <liubaolin@kylinos.cn>

[ Upstream commit bfa6296bb6a0e2333796a9507beb4605b92a9fdf ]

ntfs_setxattr() updates ctime and marks the inode dirty even when the
xattr operation fails.

Do that only on success.

Fixes: 2d44667c306e ("fs/ntfs3: Update i_ctime when xattr is added")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
[ sashal: adjusted the ctime line to the older inode->i_ctime = current_time(inode); form instead of inode_set_ctime_current(inode); in the hunk context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs3/xattr.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 92f5b4c84b72e..ed7306dce90dd 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -977,8 +977,10 @@ static noinline int ntfs_setxattr(const struct xattr_handler *handler,
 	err = ntfs_set_ea(inode, name, name_len, value, size, flags, 0);
 
 out:
-	inode->i_ctime = current_time(inode);
-	mark_inode_dirty(inode);
+	if (!err) {
+		inode->i_ctime = current_time(inode);
+		mark_inode_dirty(inode);
+	}
 
 	return err;
 }
-- 
2.53.0



