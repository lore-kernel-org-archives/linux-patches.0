Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911046;
	b=Sy2O+kCBKm//Cuc6a4eV1EvtAz5gNcZ8+CZguqKAZtcHMjOcCohFxzjIkBrs7+xUf3MA
	 jikJ1JVAYOu/7j+UNcNFDU4CTiMSd/v5i6h/svHF5RKs39hbS3VuitStEi0gjhLEjWieK
	 DalG47APNV6v61P/L+gB12TyiIgpRd7585RlbugsdqgQGLNMs8B0MfeS3Zt6xgvFmkkvJ
	 0YqAEx+d1tz0zAAOhmUVDbrgj1+PwlR/KTgP4CjG4rXsa0W7szrwUfkWRV0ZBSu6lbfs1
	 jnL5UPE711fLXb+rnUtOlPJIPpO4eQ+mgQRDBYBfLheT3YYnb+L6oSl4KBRwrjE/4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w2IJLpp+zNj+cnOzQhMvIJnqpplkdpWEvF0mfZJx2eA=;
	b=MU9iGXW3OOjv/S0yAJTGxn7aYUJy8FOg/ofxbAu/QhjwdJuNy9uaw0pTQqtx++wmIgzG
	 qWVtt2fBEUdcVKjg/B1sqFM/F5pntM/4ildemJkMv8vRsIDgx1ni+X+5Qk6EmGc5NyzNQ
	 Ivs7Iwnvk6SvD97dzJka3sQPR+G21AtvCLN3SZdmOVgSd4D30fEefi53BSv2TTgUeGeGI
	 lwkYJzvHVzfNsyQatEac+kHtSREeRnYb2QtpMmWiQAzc6Tfh6y4hfS24PgEGpNPEKu9aQ
	 E7LwHs37hBK++Gv1KZfMv9TkYWuF8nwpDe2XlaRad7Lyvdu6rV+r2fKTwTT5ZrLHB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xd9vSJg1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D6C606A331;
	Thu, 10 Dec 2026 13:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xd9vSJg1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB76D1F00A04;
	Thu, 10 Dec 2026 13:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911046;
	bh=w2IJLpp+zNj+cnOzQhMvIJnqpplkdpWEvF0mfZJx2eA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xd9vSJg12gnbezp0l4gVEpFU0ew8d9mcN6i8Dj5RBiI1cV4cjNaa/F5SaMjInHHSt
	 vUSAC1ANc/ItMHf8zzOywvrrEBLq2v2Rb+YUV6bxU3GD+YH5SqLnk2BFI/D7148zik
	 xuXhMFZqhb1THUOEXoikoAd+Bc8Gzsn7LL/GeJTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ding Feng <dingf3ng@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 289/509] statmount: retry an overflowed seq buffer before any other check
Date: Thu, 10 Dec 2026 14:37:16 +0100
Message-ID: <20261210134031.008157548@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 57ad45c1af9bb..61f410f866a71 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5834,6 +5834,10 @@ static int statmount_string(struct kstatmount *s, u64 flag)
 		return -EINVAL;
 	}
 
+	/* signal a retry */
+	if (unlikely(seq_has_overflowed(seq)))
+		return -EAGAIN;
+
 	/*
 	 * If nothing was emitted, return to avoid setting the flag
 	 * and terminating the buffer.
@@ -5845,10 +5849,6 @@ static int statmount_string(struct kstatmount *s, u64 flag)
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



