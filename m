Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384527;
	b=OGb2drrkNILCZwi0QreEw9VP5yDYi0Mtza+QiZMvAKA8i2IcO47DypdjLAUpSRlW45N+
	 hU0Mk7xqgvGfznHk3Fxx503vMwpOl6JbprwOrSfF6sCtLHQ7gfITpllIFbI+cJ/MKZKVn
	 U3aSDe/CVe+eOVErYuODLdD6WLcyekqNfID7Ezg/ijF7GCu11h1kRvO8MU9k9ZgxNqiRi
	 PakA0bSybUg0nTIwODcBkM3Vpa0QKqaxwrdCpHhGLA/rUsjHrOT8WVlSjcDVwvfZOEA17
	 4XnidEPSLvyR3ylUM/Z3hFvocq0SwCW4tItPxY8x1J38Mhq+veBk/LzrP9VW6ja2xHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mNyyPweFaQhr/kL29DrWwymOV/etlJSzup/SJkzq/Bs=;
	b=R2QzPHm2aoQPvd5juvHWj7v44Lcn7iCABepNsJrC3nZnuZlw1zUwCays1wvOt76IdjbY
	 U7jkowAISN4G8e2qoClEt8CqjEmNeYnjS6gmDhbUdcVwZN40pFqB0lBXsd0GuNy+x1Cwe
	 2c7A+wdRp828F1+ZAlZ+5budAnl5l/vySTK9cUYFSmmszdfjwAyFCojJHDa8pW37nHz59
	 IKm+mm34lOKOy0z3pp+tRmQZ2KUEh3FAlHnhvne796SQQRSl+9q2AdNNzBEncUKJ9feI7
	 YAP/KQJAmLhhe96FDwQclPfkdjseeq9PWzGrXg05JB68GPc0xLkPQw9nKudi7GYMF2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hrX6AvxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E43606A68E;
	Fri,  4 Dec 2026 11:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hrX6AvxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419411F0093A;
	Fri,  4 Dec 2026 11:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384526;
	bh=mNyyPweFaQhr/kL29DrWwymOV/etlJSzup/SJkzq/Bs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hrX6AvxSMqpUPig74lJehxs88wRCvGvQtSPLIjkp6bnEzuPi+5GwWlsMnzT2REGl8
	 TER0TqLTkjtzNZdmNGXZUzKk8C5ynvi2o8/pjJkVgjIMAqiTGXfMMvlcSyT5nTrtIb
	 vi63P3nFCsNDbkh+izFMjVcVnIEfgMMlsZJA1If8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Jeff Layton <jlayton@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0187/1167] vfs: preserve subsecond timestamps at filesystem time limits
Date: Fri,  4 Dec 2026 18:53:34 +0900
Message-ID: <20261204100706.937798471@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

[ Upstream commit 55a0c91000646b008261e3b1e15d1e774f3026e4 ]

timestamp_truncate() clears tv_nsec whenever the clamped seconds equal
either filesystem time limit. This also drops the fractional part of
timestamps whose seconds were already within the supported range.

For example, setting a JFS mtime to 0.123456789 produces 0.000000000,
although the filesystem can store the requested value. Utilities such
as touch and cp -p consequently lose valid subsecond timestamps when
preserving these endpoint values. Timestamps strictly between the
filesystem limits are unaffected.

Only clear tv_nsec when clamping actually changes tv_sec. Continue to
truncate in-range nanoseconds to the filesystem's timestamp granularity,
including when the seconds equal either endpoint.

Ben Hutchings suggested comparing clamped and original seconds in the
2019 utimes review. That caller was switched to timestamp_truncate(),
but the helper retained its endpoint equality check.

Link: https://lore.kernel.org/lkml/12c095e595836a7ff7f2c7b2a32cb5544dd29b55.camel@codethink.co.uk/
Fixes: 50e17c000c46 ("vfs: Add timestamp_truncate() api")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Link: https://patch.msgid.link/20261101113815.52911-1-dennylin0707@gmail.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
index 2147bd9fba43b..ab53dbedf24b0 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -2543,9 +2543,10 @@ struct timespec64 timestamp_truncate(struct timespec64 t, struct inode *inode)
 {
 	struct super_block *sb = inode->i_sb;
 	unsigned int gran = sb->s_time_gran;
+	time64_t seconds = t.tv_sec;
 
 	t.tv_sec = clamp(t.tv_sec, sb->s_time_min, sb->s_time_max);
-	if (unlikely(t.tv_sec == sb->s_time_max || t.tv_sec == sb->s_time_min))
+	if (unlikely(t.tv_sec != seconds))
 		t.tv_nsec = 0;
 
 	/* Avoid division in the common cases 1 ns and 1 s. */
-- 
2.53.0



