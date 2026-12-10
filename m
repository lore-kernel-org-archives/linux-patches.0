Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912282;
	b=2xKczdmUt+GHPJ2NYXMESd/RIfsKWcioPKjP6uxesNmqrnIYjtUrnpPKGDEXzpyJgMu6
	 F6A9kMgEIfsVtDrZKFcoYUkHJ/elbrvAczKmmOuJLXPar3VYldYH3bm/eRZ1MgZen1a9/
	 YgVIsDYgprJ2UnLhEjJ3zPr1zRIiImya7Gy7Hc8aCpBt1O+Rd84daaBSe8bTtyOHEyF9i
	 XQtWtXh/ylHw42lZ6WzZpiaox65D/xPhOglB49hbxJAKC/w5s+hvkmz6yupRNJ4/D/5dJ
	 O+QlD5hrRfzjl35a67FthCP9Tuf1TBIBjsDjUJge/KUveP6aAjv8Q4NKuNDf3HHK0mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ZSN1bx0TkisvFFYkYmOYrzDhMIiGtT4qqZYic5pv94=;
	b=Fx1Nbq/hNlhLHj0vzpESiswhBBcDbHn48dV2APfwXZFBjZCW0FIIeuThZU/UxRvKo/8q
	 B4GZ3wN10uZhA2bt/XAniPK7Tsc+G7k9YxBckK8D5DSRbcR9qFvORMbN3nicWtbedISXI
	 xIYG6St/JIuWm/tn4wzP4aOblI0LF5yourJzDHoIzheDYVR2nsrZkl64teXSeXyLP3Mh8
	 QrO4to6GnXVWh8uQ3WRin2yLbOWvV6hqy2i50PkqHT68R/dclNFebOiy+X0MwD6uXjMfj
	 jMjVUQyesl5xSgrdoxjasfyrsYtGKtV566vZRrXtSxNCgYDJdgb1dzDc/Knt9dZrluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bKLxivOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E7E606A31A;
	Thu, 10 Dec 2026 14:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bKLxivOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A131F00936;
	Thu, 10 Dec 2026 14:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912281;
	bh=4ZSN1bx0TkisvFFYkYmOYrzDhMIiGtT4qqZYic5pv94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bKLxivOIVG853FgROJMG5BWnht6Eu4UfEpIQw4jNyMAc3pk1vK7Lnp8SZxSfMLlHy
	 l/Knq+6wVboZBpO8BtajiIiE30uFGKP1GEhs64gehnR93O0uQ6WhD5keYk18mxKlxJ
	 xtg8YW488BJBoLvRJaAc9ioY95aD49MBndfOMo1A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ding Feng <dingf3ng@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 258/588] statmount: retry an overflowed seq buffer before any other check
Date: Thu, 10 Dec 2026 14:35:30 +0100
Message-ID: <20261210134038.727942092@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ding Feng <dingf3ng@gmail.com>

[ Upstream commit d9a8b561f8d3954b6973b4251d892e3a029ec7e1 ]

statmount_string() checks whether the seq_file overflowed only after
two earlier returns, and both can hide the overflow.

The size check runs first. After an overflow, seq->count equals
seq->size, so every buffer of up to sizeof(struct statmount) +
seq->size bytes gets -EOVERFLOW, and the retry with a larger seq buffer
never runs. The result can still fit in such a buffer.
statmount_mnt_root() and statmount_sb_source() write escaped strings
and unescape them in place, so the escaped form can overflow the
3 * PATH_MAX seq buffer while the final string is much shorter. A bind
mount whose root is a 3765-byte path of spaces needs a 4.3 KiB buffer,
but STATMOUNT_MNT_ROOT fails with -EOVERFLOW for every buffer up to
12800 bytes and succeeds from 12801.

The early return for a string that emits nothing runs before both. The
NUL written after a string that ends one byte before the end of the seq
buffer leaves seq->count == seq->size. The next string then emits
nothing, and the early return drops it with no error and no retry. With
a tmpfs mounted on a 12278-byte path, statmount() for
STATMOUNT_FS_TYPE | STATMOUNT_MNT_ROOT | STATMOUNT_MNT_POINT |
STATMOUNT_SB_SOURCE returns 0 without STATMOUNT_SB_SOURCE.

Check for the overflow before both, so the string is regenerated in a
larger seq buffer.

Fixes: 68385d77c05b ("statmount: simplify string option retrieval")
Fixes: 75ead69a7173 ("fs: don't let statmount return empty strings")
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/all/179552693473.1490262.10477620788152048784@gmail.com/
Suggested-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
Link: https://patch.msgid.link/20261125-statmount-retry-v2-1-dingf3ng@gmail.com
Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/namespace.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index a0daf5f85970d..3a4f9df2ca9b9 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5604,6 +5604,10 @@ static int statmount_string(struct kstatmount *s, u64 flag)
 		return -EINVAL;
 	}
 
+	/* signal a retry */
+	if (unlikely(seq_has_overflowed(seq)))
+		return -EAGAIN;
+
 	/*
 	 * If nothing was emitted, return to avoid setting the flag
 	 * and terminating the buffer.
@@ -5615,10 +5619,6 @@ static int statmount_string(struct kstatmount *s, u64 flag)
 	if (kbufsize >= s->bufsize)
 		return -EOVERFLOW;
 
-	/* signal a retry */
-	if (unlikely(seq_has_overflowed(seq)))
-		return -EAGAIN;
-
 	if (ret)
 		return ret;
 
-- 
2.53.0



