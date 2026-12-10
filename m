Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913721;
	b=dH+CKqt0DL2fheGlVDPFNSqpBZpRY+qejRIfj5s3XUGoFGqJLNf3fmuMysqWGSk7loui
	 rb7d0mfDwk98yRM1FsX+6jTJvW5CeUQoUeyY5HLBdL3RMP3aeKHK7n02Z1dfx1SWlDB1L
	 8nFnO/qGuRTJ4BiBLhLqow2wecPv5IRYoG675WKY257f868l9nxQiZch6UQJFb7EMJopg
	 k/WyNcHoS+n6mTdXqzrOifoUe/FmA3QbMwvc09qC/V7zvkvlmYVOD6iw4aUuZgstfTih+
	 IZ+6I0+itd5TePL4Hmi7nArqkDS3xCWKwhmGUqt833vxy1TdZ2OvZPaGW9TwUyKEJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TziuMy47DoYd9CSKF6wABchfQEzsv6JLpfxp3xm4HrQ=;
	b=wM6XLj9gBvnQ4m74HDo5p1CzegGbD4GqJzX1voMshgh6mQhTorZ0eMFeR+tcQFz1M9aB
	 Qjww56S22WmfoSZgyHftBszmTovPmJdURVZxbMzTTYGT8JZ0VudqCQ1C+eP+WsCugUwYN
	 JinORBp54RNApHkYCrHi5E+OTnb5qmitZ5S96UN/q/u7F9/ON2Us2ikGBDr/FAO06vapL
	 +zY2Q/FcBC05noE9npOGSo8ViXhPNDh3ircTT+/tk3qHDkkL5Mo/GVH5WAVbsEKmtmSla
	 zVb/GXJbA+sR2tmFnSOEEYUukQRGekRsIPuEltEdjabTfVT27zd9LBuYPjcDKH5qH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z1cK2BWY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9875606A32D;
	Thu, 10 Dec 2026 14:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z1cK2BWY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 053981F00936;
	Thu, 10 Dec 2026 14:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913721;
	bh=TziuMy47DoYd9CSKF6wABchfQEzsv6JLpfxp3xm4HrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z1cK2BWY4oU/MhEcG9y1OGOTuZImM8jG8sNbkDt0feIkyRmUx419qJkZCqK2inKM2
	 tjeH/vxMY/jVmg8ro4Emwc0qlKz4kvY5661d5pBPC3S7aXlpSBuOupUKv2czCei/ee
	 iAPyOD6TmkFjiaR1/Fxff+fvl0TEePiNIf91tUWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 005/592] nfsd: fix FL_SLEEP being set unconditionally for all LOCK types
Date: Thu, 10 Dec 2026 14:31:16 +0100
Message-ID: <20261210134032.422206998@linuxfoundation.org>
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

From: Jeff Layton <jlayton@kernel.org>

commit 246a90a5109bb2857db41f491277882ee2743b26 upstream.

The FL_SLEEP guard uses lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) which
computes lk_type & 7, non-zero for all valid lock types including
non-blocking ones. This was introduced by commit 7e64c5bc497c
("NLM/NFSD: Fix lock notifications for async-capable filesystems") when
refactoring from per-case switch arms.

Replace the bitmask test with explicit equality checks.

Fixes: 7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable filesystems")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Link: https://patch.msgid.link/20260611-nfsd-testing-v2-10-5b90e276f2d9@kernel.org
Signed-off-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4state.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 6487d9706de0a..b911c08546dca 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8398,10 +8398,11 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
-	if (lock->lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) &&
-		nfsd4_has_session(cstate) &&
-		locks_can_async_lock(nf->nf_file->f_op))
-			flags |= FL_SLEEP;
+	if ((lock->lk_type == NFS4_READW_LT ||
+	     lock->lk_type == NFS4_WRITEW_LT) &&
+	    nfsd4_has_session(cstate) &&
+	    locks_can_async_lock(nf->nf_file->f_op))
+		flags |= FL_SLEEP;
 
 	nbl = find_or_allocate_block(lock_sop, &fp->fi_fhandle, nn);
 	if (!nbl) {
-- 
2.53.0



