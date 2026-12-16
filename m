Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441676;
	b=CUBAu0Wd5LEJJyuzWA3fueMHHYBFV/6OC0ER0o0zUIDsH3dTi6UjbomHkfFnd1foa+jo
	 bxlEAKYxpsdb16mAQ03ld/OeXleIBUioHLceNyOIPRDSPIV+Wwv/0dzsnaM+Gw0R/yXTo
	 9R8vawXGZEyiz5u+QTap7I6317V97jekrM0LYVxJBcLexOvwSEksKiY1isFX1fYPppSh+
	 XOO9T9hR6oq1nHc6y1FjfojzebBEdPEhJgaupIsqqNuknZfyfiN7OJe9+37PNkg7CPRZv
	 /XbG48NlBA6LZwL3SCiteTiESDE8UIjwdxmkFR7yYxp/tpu+l+WSoi/Leu0E+B3VY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=33B62Qg/ZA7RP7glF2P1TeiFW1CbJO9KrCG8izrTZgo=;
	b=VvWfF9fm/j9rUBKaDCgOVsvOiaxFP/nfgAcTQojBJILI5xSYghkCt3bZOv3ljoeyATRS
	 o3zmQnyfZRks6PaWZjqPAo5nd856j5MBFBEnXRLvUISyd9FLEXzs6RU5m0U5lqMMYDA3X
	 HcfSZS5xSPpuDIZYqDctSwoMeunkc9o4NQjqRGKDpq8y7+gyEj4n6iA4W0MFquJZIPXU2
	 rsPre2lLbX5vkqAd3EUoevfaIP56ESOaZ90DrQYjxOj+Kby4P5O20Nc8AbsiJIpqNsbJJ
	 valPMgVpfrz+nsFAjIa7S5mRi46395E/JTwytDO3jSLvSCGRgo2btRh0Bno66p+u/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqIYIE3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BD4606A31D;
	Wed, 16 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqIYIE3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98601F00936;
	Wed, 16 Dec 2026 17:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441676;
	bh=33B62Qg/ZA7RP7glF2P1TeiFW1CbJO9KrCG8izrTZgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gqIYIE3zSeNkL+CoVtLp9wX0+WPGLxPbWXNTtCs0Zbkcw1hL53J24mro7+LeFkjol
	 VgGK4iPeKzLaz+mMEnM0wdoO6plz29+clFuTujF+bPyEQKB7085LbSKYtjKK17xHRk
	 XpWxXjyk0ECtvgxc7YyD6DqWszT8aczgBMh/POF8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ding Feng <dingf3ng@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 471/747] statmount: retry an overflowed seq buffer before any other check
Date: Wed, 16 Dec 2026 15:49:01 +0100
Message-ID: <20261216145318.765228667@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
[ sashal: Adjusted context for the missing empty-string early return in statmount_string(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/namespace.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 8c32774b1a556..c172dc31c89f7 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5226,15 +5226,15 @@ static int statmount_string(struct kstatmount *s, u64 flag)
 		return -EINVAL;
 	}
 
+	/* signal a retry */
+	if (unlikely(seq_has_overflowed(seq)))
+		return -EAGAIN;
+
 	if (unlikely(check_add_overflow(sizeof(*sm), seq->count, &kbufsize)))
 		return -EOVERFLOW;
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



