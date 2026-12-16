Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434648;
	b=IFvhXM/YYP6NYycAWQu/ombj3HFJuwoQP9XpY5iTk7gk6UCCWuEKBytpmZCuMPl8mw9K
	 Tqkd1G0wvUUbCcMWhq4pj40c4QkfrGRiMFauey6U4iH/eBiwiHAeSrWdVgURSU2vRpEcA
	 8tb7F6Xztmqww1BYUOryItdLj7nY25tp++1BAB/IJuCcZ2MoliqAlNVBOphkJBHB1/FKD
	 wPXBWd8uWseZiO8PC/2j6Iffsm0AyyRuKbEc0kw0OGj3EoR+F5XugdvLi0sddT7sS2Gr3
	 h6I7pUpYN0DRvYZjDxo3DUgNtrLNGzI4K52+wTOFu3QuhOfj+M6uP75NbffIFKjyqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E+koFEEj1shmnROjs1i11D4bQi8R7DBBbhqKEg0IHKk=;
	b=oRi+clRPjRLIG/L2FdS7hW12dDWhawwyqHc/t1Jt+fa/YOL3wRJ3V7gSFxEPmFOJdAFj
	 FuK92a2Jj/uwhe0JVhplbNu3uF73V0h4FKB7jTbcE83T9+hweDpBUbtoVmgDKMovWpVDt
	 Y1liid7pYqe9qHOwsr5AEwEMt7FKvo6VmegcVSWXQEX0NBbA6aWxfjNcs91AAEMs4z+O6
	 WaEtlVK2PIyjYczSeRvGX+B2Cn4KJ9hayxLpS4LfZvxKE7kLO1a8F6Xv2UG7LaAQ5AGTj
	 0xfAZg2SK1d4ojoDuft+QFWaMvSLCMWAUl+zX5sD3KAlaRgbIPbbhPWmmdIJ5H+Uj9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1z+xbEPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3037A606A321;
	Wed, 16 Dec 2026 15:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1z+xbEPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2E51F01562;
	Wed, 16 Dec 2026 15:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434647;
	bh=E+koFEEj1shmnROjs1i11D4bQi8R7DBBbhqKEg0IHKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1z+xbEPlUI+Lsc0enNpRscQs3norZ1B+qKfBfdc3L1+Od+Z9nhXX513lniQeg1fV4
	 5Je5DgUzI4yUC4rOjYR5J6d3ONu24tz/KOqoRGULb2DOL+pXnkh73XauVVXMM2WK/R
	 7EW3d4RFWwKv5+xHxYjzSf17O04b2YqZY1rJTzXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Czerner <lukas@czerner.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0420/1124] ext4: free fast commit replay state on failed mounts
Date: Wed, 16 Dec 2026 15:42:41 +0100
Message-ID: <20261216145352.917947574@linuxfoundation.org>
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

From: Lukas Czerner <lukas@czerner.cz>

commit f62b22b69aefa031ab65b46794a64e448edaa9ae upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/fast_commit.c |    2 ++
 fs/ext4/super.c       |    1 +
 2 files changed, 3 insertions(+)

--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2397,7 +2397,9 @@ void ext4_fc_replay_cleanup(struct super
 
 	sbi->s_mount_state &= ~EXT4_FC_REPLAY;
 	kfree(sbi->s_fc_replay_state.fc_regions);
+	sbi->s_fc_replay_state.fc_regions = NULL;
 	kfree(sbi->s_fc_replay_state.fc_modified_inodes);
+	sbi->s_fc_replay_state.fc_modified_inodes = NULL;
 }
 
 static bool ext4_fc_value_len_isvalid(struct ext4_sb_info *sbi,
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5827,6 +5827,7 @@ failed_mount_wq:
 failed_mount3a:
 	/* Drain deferred EA inode iputs from journal replay */
 	flush_delayed_work(&sbi->s_ea_inode_work);
+	ext4_fc_replay_cleanup(sb);
 	ext4_es_unregister_shrinker(sbi);
 	ext4_es_destroy_stats(sbi);
 failed_mount3:


