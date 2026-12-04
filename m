Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381324;
	b=5mTzrIi7rdcQNRPjmyrp2UeltkW9vHBJYy14ithODvTk17i46brwb7IGYFA5411IEM4t
	 BXxVovWsV+DHyCVV3Ql+XiB/PYt1f+x5EBbNtkHLhH+3mAUrnzVK27GoGzhxMhfe4/gxc
	 0ES8nWklSNlgGDpC2z7SkuF7O7hKjJLxUKcE3GK7/+3VvitLS07ghqqdqgnT3iDblCRLk
	 bUbno6apbGv0ytK3W4NT16LY353roaKV32QLU2SBUlRSKQkSp8zJ+EwcGSK1e+0mdfgFh
	 lMOTY3bPKrkP4Vh+aPcuGT6OtvQGPUvwpVPlZLMnENusGF6mzCcM4IMm5tHjtn1/9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y11OVkVqOj5XrKzuNn8Z1x72GBKjvkrGJzrxr/uz7rg=;
	b=vizD7I6nBTNszhfcwe9D5ay3liIgVuqaULcpyKYkkLSw4IcxG65hrPhkl8CbA0AO9zcY
	 BvA9jHoclNDheNUT6+dwBggaW9chIrLSVenFHe0+BFRySFvlNMiNzW1J5uxA8rWIb/cEz
	 WD4Jw4WmJcxjO9jS9OpxQ01gh5WrnfU4oLcITxl9lsrDJ4gPOnRQleVsPiZH6b9RZ/HlJ
	 N9XDhHcE/Tc88iqbH9XSFhZ5elB34JC6ArFxBByS/IKkfWdu6HHNA8IN0cFQMKZro+Ifo
	 aL5UmzY7S5VDVATbJYyZ6TYdGY8PkLqsYZmUuFqpQ++iPSyDGy+QKC0MW2Fj3fbG1mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3z6much;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87446606A332;
	Fri,  4 Dec 2026 10:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3z6much
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6AA1F000C2;
	Fri,  4 Dec 2026 10:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381324;
	bh=y11OVkVqOj5XrKzuNn8Z1x72GBKjvkrGJzrxr/uz7rg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3z6muchvRCxNMjySf/j9s+bTbf1/zSJ7KCaotw8WUV7sqAeB8dzGhcxojLrkYemw
	 Yxn4tYFJCPba3U2/jQU3DQ2fw79bNk3ltQqpZo7MSpi+Xp0OfDdv3X/xyZF/GrI+io
	 SRkOEyEvg/TJVTyAJ8Gmg6d8H6/VnJHkAj3gSOE4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ding Feng <dingf3ng@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>
Subject: [PATCH 7.3 617/742] zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()
Date: Fri,  4 Dec 2026 19:08:01 +0900
Message-ID: <20261204100651.498960585@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Ding Feng <dingf3ng@gmail.com>

commit fb5289b697c965581104bafdd875b969a1db3e79 upstream.

zonefs_write_check_limits() follows generic_write_check_limits() and
has the same problem: it stores rlimit(RLIMIT_FSIZE), an unsigned long,
in a loff_t, so a soft limit between 2^63 and RLIM_INFINITY is negative
and every write fails with -EFBIG and raises SIGXFSZ.

Keep the limit unsigned and apply it only when it is at most LLONG_MAX,
as the generic helper now does.

Fixes: ebfd68cd0c1e ("zonefs: Fix O_APPEND async write handling")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5 Frama-C
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/zonefs/file.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/fs/zonefs/file.c
+++ b/fs/zonefs/file.c
@@ -407,15 +407,16 @@ static loff_t zonefs_write_check_limits(
 {
 	struct inode *inode = file_inode(file);
 	struct zonefs_zone *z = zonefs_inode_zone(inode);
-	loff_t limit = rlimit(RLIMIT_FSIZE);
+	u64 limit = rlimit(RLIMIT_FSIZE);
 	loff_t max_size = z->z_capacity;
 
-	if (limit != RLIM_INFINITY) {
-		if (pos >= limit) {
+	/* No file position reaches a limit above LLONG_MAX. */
+	if (limit != RLIM_INFINITY && limit <= LLONG_MAX) {
+		if (pos >= (loff_t)limit) {
 			send_sig(SIGXFSZ, current, 0);
 			return -EFBIG;
 		}
-		count = min(count, limit - pos);
+		count = min(count, (loff_t)limit - pos);
 	}
 
 	if (!(file->f_flags & O_LARGEFILE))


