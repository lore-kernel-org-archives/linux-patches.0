Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436390;
	b=rf/gWv+XoZJoLRUL4vw2e2FQD7YRWob2Bn9b1bO/4ICEGKForpqxjsgdfLpUiqbJPI1o
	 dm3l7DRCUSn9euHrA15F7bo3EjVi/lk0GITy2Zaft0Q6pfilWB97Y2g2zQscZdLHP+Wja
	 77iVbmDdoKY8vcd29LPiAzFf4FM3QdZ3vEtv9FswtnVjmeA5HFnLBr2wz6Zd6F3gJAmG+
	 cvMZMfTf8dXBTvKP1lynN4J0HCeHUG3/KSgDUcvLg2Wu8EfgQjLqVUpyZTBHDBlxWwArX
	 QqPGqKcXpjFa6aj7a1mpg0ar18CdS2bxMa+dm2Mp2Mk1r4CO852Yk7zBtUc8yVg6x9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=158l+FA1lkE8HjovMtlNBLulp+i4VUyNR3fv48f/Wwo=;
	b=jd8cw4BvxY8F7a9N5wQYPKGmRihb37dntyfK8cVHpagTm7AfHIufapIqdoH9Z8CBfxsF
	 BWoQ45BHEg/9mMDK27raSkkR25staa38wAEYxKNUjmH2mGnNvDzpU0fs3V5TxPAYpo76n
	 YHxrUIoqm9z4a6wiVeAeVau2hT/VJcmChqULxyBWR948K4zOt725sB3rA4u/+Ml34pcTj
	 GzenwpRYvRzajHfriwro0oVSG1OEmDsqtJsVXtMCza0ceZ1kr0bh8rx+hvh+wrcis8VDB
	 h4B0ZfAvCrghdK4lgAqya2h2aFv6rTGrUkF3ai7ARd2F1DkUzfZpBTCmzHv+kbgKLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E++hYSZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84326606A31D;
	Wed, 16 Dec 2026 15:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E++hYSZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91981F00936;
	Wed, 16 Dec 2026 15:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436390;
	bh=158l+FA1lkE8HjovMtlNBLulp+i4VUyNR3fv48f/Wwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E++hYSZyS7JAb09yw13iOTW48tkFN/K1tzcZSmH3qgVMuRVOJa10SzuxVMVY4xZdQ
	 0p4ocBrZL+i28S2vTiuNRwq+a4KLi/o+A+vzh0XVpAK6ZKri6VZRqnC3bCpfpTy7r6
	 gGgf1gzBRSiqeN6q+SmqWpdSQdizoQFm3DyacgyM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1040/1124] smb: client: use clear_and_wake_up_bit() for the inode flag bits
Date: Wed, 16 Dec 2026 15:53:01 +0100
Message-ID: <20261216145408.815201216@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit f5ed6b20ad03c3de05d90f998401041e5715372d upstream.

cifs_done_oplock_break() clears CIFS_INODE_PENDING_OPLOCK_BREAK with
clear_bit() and then calls wake_up_bit(). clear_bit() does not return a
value and is unordered, and wake_up_bit() checks for waiters with a
lockless waitqueue_active(). The comment on wake_up_bit() requires a full
barrier after the bit is cleared and before wake_up_bit() is called; the
comment on waitqueue_active() explains why: without it, the
waitqueue_active() load can be satisfied before the cleared bit is
visible. The waiter, wait_on_bit() in cifs_get_writer(), adds itself to
the wait queue, sets its task state (a full barrier) and then tests the
bit. The waker can therefore see an empty wait queue while the waiter
still sees the bit set, and the wakeup is lost. The writer then sleeps in
TASK_KILLABLE, with no timeout, until it gets a fatal signal or until
another oplock break completes on the inode.

cifs_get_writer() and cifs_put_writer() clear and wake
CIFS_INODE_PENDING_WRITERS in the same way, for the wait_on_bit() in
cifs_oplock_break(). Holding writers_lock does not help there, because
the waiter does not take it.

Use clear_and_wake_up_bit(), which is clear_bit_unlock(), then
smp_mb__after_atomic(), then wake_up_bit(). This also makes the clear a
release operation, which pairs with the acquire semantics of a
successful wait_on_bit().

A 2024 RFC series converted these three sites in "[PATCH 9/9] Use
clear_and_wake_up_bit() where appropriate." (link below), but that patch
was dropped from later versions of the series; this completes the change
from that RFC that was not merged.

The outcome is allowed by the Linux kernel memory model for a litmus test
derived from the code, and by the AArch64 and PPC models for a litmus
test of the same pattern. The fix was checked with herd7 on these litmus
tests with the barrier added (LKMM, AArch64, PPC models: forbidden).

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: c11f1df5003d ("cifs: Wait for writebacks to complete before attempting write.")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20240819053605.11706-10-neilb@suse.de/
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/misc.c |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -342,8 +342,8 @@ start:
 	if (test_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags)) {
 		cinode->writers--;
 		if (cinode->writers == 0) {
-			clear_bit(CIFS_INODE_PENDING_WRITERS, &cinode->flags);
-			wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_WRITERS);
+			clear_and_wake_up_bit(CIFS_INODE_PENDING_WRITERS,
+					      &cinode->flags);
 		}
 		spin_unlock(&cinode->writers_lock);
 		goto start;
@@ -357,8 +357,8 @@ void cifs_put_writer(struct cifsInodeInf
 	spin_lock(&cinode->writers_lock);
 	cinode->writers--;
 	if (cinode->writers == 0) {
-		clear_bit(CIFS_INODE_PENDING_WRITERS, &cinode->flags);
-		wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_WRITERS);
+		clear_and_wake_up_bit(CIFS_INODE_PENDING_WRITERS,
+				      &cinode->flags);
 	}
 	spin_unlock(&cinode->writers_lock);
 }
@@ -393,8 +393,7 @@ void cifs_queue_oplock_break(struct cifs
 
 void cifs_done_oplock_break(struct cifsInodeInfo *cinode)
 {
-	clear_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags);
-	wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_OPLOCK_BREAK);
+	clear_and_wake_up_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags);
 }
 
 bool


