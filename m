Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914007;
	b=2Pt+x2GSKIJGh84Bxq6hIKaCd6eOyC+oOOl6weuNPirsyTuzzawuF9QEMv3/xxpiQVra
	 82O10c5D62BV6Y8T8100ejLBRVNhh+GuoUbO63BDBNdCEU5t5s6KXxlTj1cwBActUetFs
	 I3ejB0EoQJwojmQn+R0SjeX9t+Nz+6r3qVZinXOxTEV71PWi540vPNmqRhxmTA7W3t+FV
	 XkG+KUD8RUUXD+dtPfLVAOuba70LpWF5z8/Q73Xww0hr2NjnOdBWIkGYXctXe5KicvdZf
	 Z00IrtU94HGpOK/14AvxhX59mUMokSCgW51ptHzB8POufvAsyCWDjUzyIjV5Cwj2MZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FkPjPieAuXtAHG1xFtE8eixQhIZNJ/ukKGwSPvFCfMs=;
	b=1fho4ln/haRp0lFcisFRl2NAaJlCE/nNOm41GwJm+FlFArN68h5/eqkG7/W3rjuaFDGE
	 iqCYuwprWrpA0YGCYB/bedGDUUnMBmIQcLYeRt+KShN0+/Us455wsztwEuBEtGqD+z5lN
	 ta2Uqp2D1iBdAgMBiiFvedNifOUH5Bn9MFJZ6sdGBkP/HNtRopvs/Uz3hz1ZdPdNqmQ+h
	 wSok657P0ICQM7WMyth5OUhx/DQ7k5SsSOh+x6F2Oi1ykIcZr7+hInN65+7usQjRTRgLo
	 9rR/ajiLQjR84rCAeXQgZQ1fHnRQo+n9EkyNJFytt216iXqC5Gs18omgWqSEAMXyHjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ue7Qt1rR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDF6606A31A;
	Thu, 10 Dec 2026 14:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ue7Qt1rR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02D31F00A10;
	Thu, 10 Dec 2026 14:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914007;
	bh=FkPjPieAuXtAHG1xFtE8eixQhIZNJ/ukKGwSPvFCfMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ue7Qt1rRBxQ0RcxPNd4/tqFLFGdFeh3zEC57kj2PEjXC7YRQfb6batfTaCjQ58yCN
	 kUYC6TdvTyJJThxZWvNQ95U3ge+MZnmQ7J5NYNovgA4njJQPiUPgM+kFDbBCFRG50v
	 mNaq2m/0PtR5REVbHgf422FW3hZMX60HYjEm+E54=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Paulo Alcantara (Red Hat)" <pc@manguebit.com>,
	Steve French <stfrench@microsoft.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 115/592] smb: client: dont trust DFSREF_STORAGE_SERVER bit
Date: Thu, 10 Dec 2026 14:33:06 +0100
Message-ID: <20261210134035.340798710@linuxfoundation.org>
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



