Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443116;
	b=5ZDx/T3cDA95S3eg+vuZ8cC6Q5XpaPE+9gcXGf/MEgpKHo3lYKPdi+R+4IgFmvfmjW7M
	 ARXgkPkREWsDWTaDoPL8SlTpKcez0pZYJHIjKuwHdS6g0wtvxJsj6KXqunlzmFPkm1yDU
	 2ckPF5IHzWD2WfNnpwRARy8cu04F6vLVpKxkyQS+ov0Q6/Mg9Xvj3Qra0wi5bxvPZCVMb
	 xM/uBZXu6jpedy/IfSEz7DfAFv8gj1tydkY/k2RAJr/NKbdthtMqBtgnYeCD0Yd/mUbcX
	 558GPCBEstFZYpCKGwjA24198HCAasUD/djt2/BP03AEDOtuSC5uw2d77pdRW8Ill1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FkjKEF46lOMt+/KhPj+ccmyFAISiYAi30r8J1wIoXRU=;
	b=qR756y0Eeq3DDqyA5nC58YvPLH5EIwc2kaOw1Cfil7L/1ZH9Su1Fs8b/nX1PHyekq2OX
	 nZAh68m7Xw2GC8ImM+Br+zZMzB6nPjJckwIVgTD+1hztcq8RDKW7wd85r7niS9fTcPxLW
	 teCtLRE9FZBE0rmb4Xihba7ScaY/+l4ZicspURf3JzgVODLt7NhmfvR3aYVW5Ec4157F+
	 wt+pt5cJ1ZgKdg3M1aLAWHLWLuvJD/X0d2SLs82lHQ3KFgnU86YtmwNWOFUWZQ1WtRBTI
	 HDZiFcw4F4ah6J8hE6851X5UD0OtixVeIvX9E8/cFlnEa46SsJDxuhRtOrLDCLZ+LrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGUWpABL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDE1606A327;
	Wed, 16 Dec 2026 17:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGUWpABL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 084781F00936;
	Wed, 16 Dec 2026 17:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443116;
	bh=FkjKEF46lOMt+/KhPj+ccmyFAISiYAi30r8J1wIoXRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OGUWpABLvAp5rA9j1Ob4JZQxsQvnDpPCoo/JR7zQPiOge95r1BWMlPsZLbO6PtX7Q
	 mi0S1fdZotWZTtWN+Dyn0rEEP9hWNRDsoas1VOzsWamaXjCQx1+vF433WbaYBqD94V
	 PoqJ0ldAVSic5L/IKefE/A8QTg8DvNPnfWazQY5Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 276/631] ext4: cap migration extent length at EXT_INIT_MAX_LEN
Date: Wed, 16 Dec 2026 15:47:32 +0100
Message-ID: <20261216145301.438067573@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit b0a3f2c102e8c718e03be45f831e279ba9f6b112 upstream.

update_extent_range() keeps merging physically and logically contiguous
blocks without limiting the accumulated range.  The maximum length of an
initialized extent is EXT_INIT_MAX_LEN, because the MSB of the 16-bit
ee_len field is used to mark unwritten extents.

finish_range() can therefore store a range longer than EXT_INIT_MAX_LEN
in ee_len.  A range of 32769 blocks is stored as 0x8001, which
ext4_ext_is_unwritten() treats as an unwritten extent and
ext4_ext_get_actual_len() reports as 1 block, so the migrated file
silently loses its data.

Stop merging once the accumulated range reaches EXT_INIT_MAX_LEN, so
migration creates several valid extents instead.

Fixes: c14c6fd5c56a ("ext4: Add EXT4_IOC_MIGRATE ioctl")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260910034000.3155420-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -70,7 +70,8 @@ static int update_extent_range(handle_t
 	 */
 	if (lb->first_pblock &&
 		(lb->last_pblock+1 == pblock) &&
-		(lb->last_block+1 == lb->curr_block)) {
+		(lb->last_block+1 == lb->curr_block) &&
+		(lb->last_block - lb->first_block + 1 < EXT_INIT_MAX_LEN)) {
 		lb->last_pblock = pblock;
 		lb->last_block = lb->curr_block;
 		lb->curr_block++;


