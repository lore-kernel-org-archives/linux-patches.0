Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439936;
	b=g0c7bE5z8HvTlQeEsMhCqNQjQ469KWDUfFn5JClBiJjwHzZzZlyHgU+J9Q9gXN3Mnxnl
	 OLy6UhVOH8k6GAbw3PhNU9fo2k/fkWxk5SbSGc4v654/Wpfb7KdBCGkoRJLsTPLlAoe6n
	 kEbjDbgml8878UPd15b2GEgF9kepeh1940Jmif+0jNI9eNGsTjpTl20LB9RJUNBAmlKTc
	 3g+OHikrGW71fbV7ieAVaVvXppUanunc8UAyNaCpnW2EdX4IERwZAChipo/v1+6laURcT
	 jlNLX3VHZhB1mDDLmqtVV227wPOhYBJIWNmT1n126/tF3mQDM+WJ69S1AGoIvixFrGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kVm39qsmdIxNUpKj1gMkk2Vjl9rQEVlDyV8LYQU/R8Q=;
	b=FempJVVurTHMpXYKamZRZO0tVJZ3NouZrKSMoYaWva0I0sIKzNo5DeNhZTcbPanwaJWs
	 63jYUjlr47Q8TMilR/lZBgbYbnOQ/JMO9WJolRhv/MwoTaMBTsvkUVbpd6JJ1IROQWqPw
	 GbLdcvw3XodjNNsVqrU0otr8mv6Hz6XE99AYdMWC/ynwzRrsjlsSk3nB+zkwnAjlLgHvf
	 su1Wds0hp47L08E2v8Ceiv5CWiBjADukTPqGsp7ZU/WGEgqWucf3fvIHCQf/h8bK1pM8J
	 rFho9Xj4R6AlC+XKUhecK5p2qu3956pIPOZasQtE1L4NFPHI9XLrN+72UWU9NqBL2DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pnzjX7vE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF792606A31D;
	Wed, 16 Dec 2026 16:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pnzjX7vE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEB61F00936;
	Wed, 16 Dec 2026 16:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439935;
	bh=kVm39qsmdIxNUpKj1gMkk2Vjl9rQEVlDyV8LYQU/R8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pnzjX7vEByf6D9XTF35mEOrwRQep8sNP4+sVauZpgHCimZuO9jHaLvK4oVrYPs/t9
	 Y06mLh5KVikinghSt5EjAQwWlXzzXblEYw1OLeawwC66YbEf3n8hELbQB3ukbCTqG8
	 NanvnbeUfGZHvb4JogPXbG4kxibHozW19KfoKpmo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 873/986] ext4: return an error when a journal block is not mapped
Date: Wed, 16 Dec 2026 15:52:12 +0100
Message-ID: <20261216145349.859327987@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 2cfcd9fa8734c1c526de8a17bda00db0a454e276 ]

If the internal journal inode contains a hole, ext4_map_blocks() returns
0. ext4_journal_bmap() logs "journal bmap failed" and aborts the
journal, but also returns 0 and leaves *block unchanged.

jbd2_journal_bmap() takes that as success and uses the unchanged logical
journal block number as a physical filesystem block number. Journal I/O
can then overwrite filesystem blocks outside the journal despite the
abort.

Return -EFSCORRUPTED for a hole, matching the error passed to
jbd2_journal_abort(). Keep propagating negative mapping errors.

Fixes: 62913ae96de7 ("ext4, jbd2: add an optimized bmap for the journal inode")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261016103726.98553-1-kmehltretter@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/super.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5874,7 +5874,9 @@ static int ext4_journal_bmap(journal_t *
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
+		if (!ret)
+			ret = -EFSCORRUPTED;
+		jbd2_journal_abort(journal, ret);
 		return ret;
 	}
 	*block = map.m_pblk;


