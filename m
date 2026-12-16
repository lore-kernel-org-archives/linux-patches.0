Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434664;
	b=ezMnrBG9Vpn6INfTmuWTvieU/OE8WgLH9ZSZP5TaWZJhAqZKWxVVg67o4tiHyY2TKkmy
	 hJfTZAFJCeprFVAIJ/OAaMsLBn21QUyzHt990FAKEvmqPlXTiw+0ZWsrlfpKi9D4ap4TQ
	 VcuzfzzQWuBPEBz5C6xEzlJfQsFjDlxtFqfmM4ey4H1dsBZ1y/RiJIkkkYjsAPdjaPowm
	 x/BHioDyY8XHFmJ3ErrCTOBQZKDv4jT2DTxJvZtf82xw2q4/XIaM/V/2ZWOlchjsnziQn
	 6b1wOiqSH16kYLCBAOKSetLE8RY0OITIHJIrj06cileXbcY1r1tRMfYkyrJCHQb3ncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s43k49heFnS/Gl6ezXgMEJvCBWiksVKo+a44KlS5wYc=;
	b=RhTZCWtOQQLOkCgZ8hs2Sy2WbZipj7prwvY14rB+cELUL85d167wOjcQyLw1TfaJI3Uh
	 H2vkLJo76aAUlDyzqfZgMmQR6ofTZbynkFsd8iYU9hOQjFaWQG7ak4V+t9pe3R5QpJhBr
	 J9l/C9cHIHvs9Rk3CiI2/fSiweu8s+k8+bEvAFlLqUVllUwZ6S/G1V5riHC+SG33nXIJ6
	 sdF+uosfE7MQ4Fc33uBF8WgWjHQ20sr++G5hqn7/75Jsgp5K9QgNLIIDskJPXoVaAOiZo
	 ovkr8rceP0YswK6RxnIAOzMrTCDOyj1h8A3qd1LOyW2mTvGH5gI/pdRsCJAAf8mdwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLMtmPR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F4E606A338;
	Wed, 16 Dec 2026 15:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLMtmPR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E641F00936;
	Wed, 16 Dec 2026 15:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434664;
	bh=s43k49heFnS/Gl6ezXgMEJvCBWiksVKo+a44KlS5wYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jLMtmPR3fGqR15mJLngY0E0XSqqBhNPe1RLHQUf3DNi9dlcEB5dHIrJmRvHFMGjtX
	 5Yx9q7ZBNC85bhc12lIoB8KEHnaYRlNgucDOPZEdbTrV7YUItA8JufXsiJ10WRZHaH
	 trDZ6iAGIgeGnMZQa8Ol+gQeP8ilhsYTFuSWWanw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	shuo chen <1289151713@qq.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0426/1124] ext4: fix WARNING in ext4_journalled_invalidate_folio
Date: Wed, 16 Dec 2026 15:42:47 +0100
Message-ID: <20261216145353.079559147@linuxfoundation.org>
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

From: shuo chen <1289151713@qq.com>

commit 263f338d312a7a57ce50591142e743e5782c628f upstream.

Call the ext4_wait_for_tail_page_commit() helper before
ext4_truncate_failed_write() from ext4_journalled_write_end(),
which avoids invalidating the folio while it is being committed.

Closes: https://lore.kernel.org/linux-ext4/CA+0ovCgxFN3TLpdS_O_Z48sARuQ-WR-JLDCqQWEmd9ELtkzddA@mail.gmail.com/T/
Suggested-by: Jan Kara <jack@suse.cz>
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Signed-off-by: shuo chen <1289151713@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_87F5A404ED65B0B1349C60E830C485716705@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -56,6 +56,7 @@ static void ext4_journalled_zero_new_buf
 					    struct inode *inode,
 					    struct folio *folio,
 					    unsigned from, unsigned to);
+static void ext4_wait_for_tail_page_commit(struct inode *inode);
 
 static __u32 ext4_inode_csum(struct inode *inode, struct ext4_inode *raw,
 			      struct ext4_inode_info *ei)
@@ -1610,6 +1611,7 @@ static int ext4_journalled_write_end(con
 	if (!ret)
 		ret = ret2;
 	if (pos + len > inode->i_size && !verity) {
+		ext4_wait_for_tail_page_commit(inode);
 		ext4_truncate_failed_write(inode);
 		/*
 		 * If truncate failed early the inode might still be


