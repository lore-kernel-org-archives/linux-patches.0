Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439938;
	b=ms4f0qc9LImO30LLTQIim7MhJwSb1CePYbepgI+wAZBIUGcLRcvBGtaHMjnuRUO0370H
	 obGJKVlAbBsurZt/2Is1519ymrNjkc9SPw6uYzX1zsHQTX9rEqGbzekPc4FeYInEeGhgB
	 MIl6u6tqEWQ9SU1iNilX1F8IR5hWHfZXLOAQ81QRF7wgXpQf/qjFfJguwOH9oEcPoO3hn
	 3/uIg1+kJJnV/CNBsXufm8AScqfTStbagSqPIXeH86JovUlNv7D4KNCoUHRqcmcu07uY4
	 em7QrpNZSBkNCT6yiNSu89Jjc2y0BgLp1gLAlOhl9gfXVw7mlFCtpmdLntpv67JW0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVN0WFmlohlhaR0yZJzx4J5sivowu1q52+WgC/HxYB0=;
	b=lsRvRTbw4gW7eE98Uin1HWJl4swsfUttvvuybBylg3a6W5pkqfSwr+wei+SbJ4IgjfEU
	 T06ZQ8ampnXYXgelZXZ+gQW3GjoWhUk5+GRd4xc9Mwnds6+TPGxRBKVXADcYQXiVvc/mq
	 30e71y/TiVwY+lgabpVfzr/btWsRIQ/8AXULQ2EBFidSEjld/4T7VTH3Mk2felxvBuys3
	 Y5U95LFREOJCFmH9MwsZdDst/GYP888DUHtT0T8jcxQHbBJmdnYTyNcJ+SoS0Q81PH0F5
	 mvoll4tvXxqK6adXmnfP3svh8UZbu1bKG6EAZalmho/DGbWxFylacl6sIfN9U20ESkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LuV+fzUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D2E606A31D;
	Wed, 16 Dec 2026 16:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LuV+fzUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F08FF1F00936;
	Wed, 16 Dec 2026 16:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439938;
	bh=fVN0WFmlohlhaR0yZJzx4J5sivowu1q52+WgC/HxYB0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LuV+fzUxtw1p5vTb9Z+CMFljuGDMmpCv4nceKtxyDBl0+MZ18hMwtSlmV4H42Z/W7
	 CwK0Z6fnxacjMeBG0FWDqlO1OZ7YB1uYM9/XXY8Y9p75sazfq2f3opcJV3DzmNUoYH
	 bqE4JRr7NnSV+UJAOSIKBmGWshVKxJsEysGYvBNE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Czerner <lukas@czerner.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 874/986] ext4: free fast commit replay state on failed mounts
Date: Wed, 16 Dec 2026 15:52:13 +0100
Message-ID: <20261216145349.884769297@linuxfoundation.org>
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

From: Lukas Czerner <lukas@czerner.cz>

[ Upstream commit f62b22b69aefa031ab65b46794a64e448edaa9ae ]

ext4_fc_replay_cleanup() is only ever called on the success path of
__ext4_fill_super(). Fast commit replay runs from jbd2_journal_load(),
so a mount that fails after that point leaks the fc_regions and
fc_modified_inodes allocated during replay.

Call ext4_fc_replay_cleanup() from the failed_mount3a error path, which
every failure after jbd2_journal_load() goes through. Do it after
draining deferred EA inode iputs, so evictions still run with
EXT4_FC_REPLAY set. On paths where no replay happened both are NULL so
this would be a no-op.

Failures after the success path ext4_fc_replay_cleanup() call fall
through failed_mount3a as well, so set both pointers to NULL after
freeing them to avoid a double free.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Signed-off-by: Lukas Czerner <lukas@czerner.cz>
Link: https://patch.msgid.link/20261024104407.1037354-1-lukas@czerner.cz
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
[ sashal: Adjusted context at failed_mount3a because deferred EA inode cleanup is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/fast_commit.c |    2 ++
 fs/ext4/super.c       |    1 +
 2 files changed, 3 insertions(+)

--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2034,7 +2034,9 @@ void ext4_fc_replay_cleanup(struct super
 
 	sbi->s_mount_state &= ~EXT4_FC_REPLAY;
 	kfree(sbi->s_fc_replay_state.fc_regions);
+	sbi->s_fc_replay_state.fc_regions = NULL;
 	kfree(sbi->s_fc_replay_state.fc_modified_inodes);
+	sbi->s_fc_replay_state.fc_modified_inodes = NULL;
 }
 
 static bool ext4_fc_value_len_isvalid(struct ext4_sb_info *sbi,
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5716,6 +5716,7 @@ failed_mount_wq:
 		ext4_journal_destroy(sbi, sbi->s_journal);
 	}
 failed_mount3a:
+	ext4_fc_replay_cleanup(sb);
 	ext4_es_unregister_shrinker(sbi);
 	ext4_es_destroy_stats(sbi);
 failed_mount3:


