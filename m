Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915625;
	b=Rl9pFlkKPYeNvXSF4XDbEBRBeU6ItdVHz3UqMi21GtiAQV+PAfCOgAqBqhY7ZmJaQfvI
	 5yzyO1zatE3zMXEbOj68WlLd0PCPWvgsQm35egh68SwI/Dp+MxvlDwDyP6RGgYikviWlG
	 +Esv/mbGtPDLTZgnHymY7i/hvSRLZh0dpQAvI4rlwYFwfNiMCElN+itenJ1loc4Pq35Yb
	 EbM399ZC0V013m2C4dJZ/93ZJ3sBSAMV38GRj9ksWPCn9CMf22we3IcbaRwlIIDL3vYdA
	 O+uaux3fHT+wQWprv5IB++JwNdIO/tDeYntb2NEd0FyK1iOlVbJKI9aV4QzShFS/dMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zq7Z1JXmvzdxWpsXw+f1a0qvFNkRhDdcPv+A8e9n8TA=;
	b=CdJdfTtyRjNFCt+G0nhWqpny+Dpho6rNxKP96qDMZxA+91a6wvjqKi5sYwfiHVn5WplR
	 0Gar5c41AahQlsdnGsqq9e7zKr/3pkeCe8k270OGP8iJyJvm7AW6bmI7u++dioOLyL7Oq
	 HYF0iRlWQ43VhvpMPiXZRPQASUuLUPMLEmk/U1am1QL3hCTTZu84AbMkdakakldgFuZpT
	 4G0KTQD3MDg/+CzwNPzu7OEwW/+fSouIQg2no37/g+mQyAS+Z8Cwyc0VnFQnpx5OcQtc+
	 1k3NvKyiVY76Ge8pOW2Dh7pw9BL5XnpMgopLkpcr8vHofSFnNL9hibU1C0UJ49+qRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SlGTeCsw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDF8606A31A;
	Thu, 10 Dec 2026 15:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SlGTeCsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7811F0092B;
	Thu, 10 Dec 2026 15:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915625;
	bh=zq7Z1JXmvzdxWpsXw+f1a0qvFNkRhDdcPv+A8e9n8TA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SlGTeCswjrkvRnUvjGjeUZb2UIvq53uR22opVerIMhtGj6nLi+vE8kfUw/TKFNkZJ
	 DSAOEy/bTD1yemE7aVeZnuSYCaotSnUnWXLcWRX7n6zXqvZbQtBHoyeixHgrYb6+m/
	 ZGoNZabZmA/yQVp86dlmauU3METwyhtZjHn5hoBI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Paulo Alcantara (Red Hat)" <pc@manguebit.com>,
	Steve French <stfrench@microsoft.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 098/502] smb: client: dont trust DFSREF_STORAGE_SERVER bit
Date: Thu, 10 Dec 2026 14:34:06 +0100
Message-ID: <20261210134025.805779288@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Paulo Alcantara <pc@manguebit.com>

[ Upstream commit 77c2e45dbf9d2ced21d2cf6cc3b2a048d57ab7ad ]

Some servers don't respect the DFSREF_STORAGE_SERVER bit, so
unconditionally tree connect to DFS link target and then decide
whether or not continue chasing DFS referrals for DFS interlinks.
Otherwise the client would fail to mount such shares.

Signed-off-by: Paulo Alcantara (Red Hat) <pc@manguebit.com>
Signed-off-by: Steve French <stfrench@microsoft.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dfs.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/fs/smb/client/dfs.c b/fs/smb/client/dfs.c
index 06d9cac3c686e..c191a20f5f21e 100644
--- a/fs/smb/client/dfs.c
+++ b/fs/smb/client/dfs.c
@@ -147,25 +147,27 @@ static int __dfs_referral_walk(struct dfs_ref_walk *rw)
 			if (rc)
 				continue;
 
-			if (tgt.flags & DFSREF_STORAGE_SERVER) {
-				rc = cifs_mount_get_tcon(mnt_ctx);
-				if (!rc)
-					rc = cifs_is_path_remote(mnt_ctx);
+			rc = cifs_mount_get_tcon(mnt_ctx);
+			if (rc) {
+				if (tgt.server_type == DFS_TYPE_LINK &&
+				    DFS_INTERLINK(tgt.flags))
+					rc = -EREMOTE;
+			} else {
+				rc = cifs_is_path_remote(mnt_ctx);
 				if (!rc) {
 					ref_walk_set_tgt_hint(rw);
 					break;
 				}
-				if (rc != -EREMOTE)
-					continue;
 			}
-
-			rc = ref_walk_advance(rw);
-			if (!rc) {
-				rc = setup_dfs_ref(&tgt, rw);
-				if (rc)
-					break;
-				ref_walk_mark_end(rw);
-				goto again;
+			if (rc == -EREMOTE) {
+				rc = ref_walk_advance(rw);
+				if (!rc) {
+					rc = setup_dfs_ref(&tgt, rw);
+					if (rc)
+						break;
+					ref_walk_mark_end(rw);
+					goto again;
+				}
 			}
 		}
 	} while (rc && ref_walk_descend(rw));
-- 
2.53.0



