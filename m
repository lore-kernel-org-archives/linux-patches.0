Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385563;
	b=nZzxu/X99osNa9r7V7Rxt2yfxmxaq8ZU1rt6UwbtmMyS2vghsfgMSKatHwYy93r6BzbR
	 +FRgn5Mky3ycbw1mHuZIXn4oywPocFhVPpx4whCba7X6SDAye1+wGogYOFGKLJLIh9JAc
	 tqWHgZNfLkKLk9fH+YWmGKt0A9vOeUZ7QHSH3qsI/vCtdldOynZie4GNqao253JhpX+dc
	 lV3OhBbpFBDsIx8wxLhPQojLxUVjR8/HJF1x9Sa2abrXWstHRRyjkeG8bcqLvEphkzFVC
	 DtFopeAKXN3E4lRLJbYPb59+IhO3nEsM0E2tNZSS6NlhwJfJsN9PJ05U5qAsdjhwNKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3WVQDVv8mDBwHzjlbAclvD8ifd0s1zOO+vP+HjzGFdM=;
	b=1iDoIokqMfT7EO+W7TChnBTrtzpEAOEVsyfja3gyuTfCfHvXMhjt3aHSL6iF9ld8SDwn
	 2HA5gQlcovPLH31h/qWJ/wmeYYofrh5QCiAPAp4E4AaaWL0dwstpgkKiUBOflUv7RU9CT
	 Z1+fu6IZPoQVonR7DEvlSvJE+Za4UX0NNl/Xa6dF5g936NlUjkw+JM96y0mR6BjvO1G6c
	 r2S73cdpzU+Cxa3ZCPPu4wmR0AfLE//qMxu+hIbbhGeT1Mgy3DMIxr8wTxQbfTziCk+8d
	 wdlh1r/7Xo/VZ5q0Oj1YFodN12SlHilkg06YZD4NQLtakJLPdQS73F/at4AWr62OM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pP8QOybF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1135E606A322;
	Fri,  4 Dec 2026 11:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pP8QOybF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392841F000C2;
	Fri,  4 Dec 2026 11:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385562;
	bh=3WVQDVv8mDBwHzjlbAclvD8ifd0s1zOO+vP+HjzGFdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pP8QOybFQS7j1Wsm0/kE58H7ozOVHH0CiU5oVpK38wNUH3bSog/0Aleio5ZLPIwua
	 gEUXlYtVuSs1I+ejjgs5pHAo8smTTYR78iND9Z6geUfLzr42EBgg1fKDv1lmv3rxnz
	 fIeWUxNuJIHOi1onWiXVqKDNEelYxVKHXOipB66Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+a2626a25eb2595e3ec3c@syzkaller.appspotmail.com,
	Edward Adam Davis <eadavis@sina.com>,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0602/1167] dm cache: reject kcopyd client destory if it setup failed
Date: Fri,  4 Dec 2026 19:00:29 +0900
Message-ID: <20261204100717.737560909@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Edward Adam Davis <eadavis@sina.com>

commit 8b97b168eb4d3affcf23d2980a0c3f35ed9262e2 upstream.

The value of cache->copier is -EINTR when failed to create a rescuer
kthread for wq kcopyd, in cache_create(), the code jumps directly to
__destroy(cache), it merely performs a simple check to see whether copier
is NULL, potentially hitting:

BUG: KASAN: null-ptr-deref in dm_kcopyd_client_destroy+0xae/0x480 drivers/md/dm-kcopyd.c:980
Read of size 4 at addr 0000000000000174 by task syz.2.19/6560
Call Trace:
 dm_kcopyd_client_destroy+0xae/0x480 drivers/md/dm-kcopyd.c:980
 __destroy+0x172/0x2f0 drivers/md/dm-cache-target.c:1973
 cache_create drivers/md/dm-cache-target.c:2604 [inline]
 cache_ctr+0x1674/0x2bf0 drivers/md/dm-cache-target.c:2649
 dm_table_add_target+0x58d/0xc70 drivers/md/dm-table.c:749
 populate_table drivers/md/dm-ioctl.c:1602 [inline]
 table_load+0x325/0x8a0 drivers/md/dm-ioctl.c:1645
 ctl_ioctl drivers/md/dm-ioctl.c:2221 [inline]

Set copier to NULL to avoid destroying a invalid kcopy client.

Cc: stable@vger.kernel.org
Fixes: c6b4fcbad044 ("dm: add cache target")
Reported-by: syzbot+a2626a25eb2595e3ec3c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a2626a25eb2595e3ec3c
Signed-off-by: Edward Adam Davis <eadavis@sina.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-cache-target.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/md/dm-cache-target.c
+++ b/drivers/md/dm-cache-target.c
@@ -2554,6 +2554,7 @@ static int cache_create(struct cache_arg
 	if (IS_ERR(cache->copier)) {
 		*error = "could not create kcopyd client";
 		r = PTR_ERR(cache->copier);
+		cache->copier = NULL;
 		goto bad;
 	}
 


