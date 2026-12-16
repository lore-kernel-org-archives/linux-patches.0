Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433950;
	b=EIQwnAAVaRyaZaCVN1kO9YH8+BgIRIr4IW3eqAY1vIGrg8sGV7SfODgyZPtKtextzeGj
	 MCKLbBc4SwFiEYCEeZWgK6KgnJIJeEgOyy1WJlosUNvf5JnHxMKvBCoYiovcGPRrNBv1w
	 +A6CAFKycEUf4BWBGsiay/dCcjIMYje5m5WQuFgPpIjHwC8Xm3OlDi2L0utnwG4ZSCpXg
	 Ikb0cGSl/CqJbSpW+JTKxifWfpsKoF/PqLPAXrPVCYFomU10xkV0NBmHbukWJc7tEg67u
	 MXTIh2AtUFge6YOnEyLyx6TuQlXLR5K5mUCmvlRcOXANwW1FvsB3ryjHOWWqkKV8HEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M+h7OtdEb8YStB4invMSkGYT1MiiS5GfFHovb4EsIKw=;
	b=gV1vWl7GdO8XNxJoKw7rgOJWaD/QQfU9TyGXb1eB+Rpc0JyPEOqh/bsxAn+IzdvFbk7s
	 lUE/4xTSyjADBLa5HJauaW1jsQIETDPpopy8TFeUnwiE7MZxr5GgLhMPOtcaNE80EZLrw
	 9UA+4KaLgMYa8saHXvrHD0OxIue9s1a4G+dWH1NCPyiDcbGmsLNAZsFXnuRrEjx9p2Opa
	 czsGcMFJnUAuK0zniwLsSR4Pv9GX6kGQBR7AVpNkU2ieWjdRh1qAPUq9b/oEVAtHlQec2
	 9LfsVt25WPbuYCPxxPCZVyr3Bww3RMqsyfTXVkDz1lpx9gHK1zq8w05mIVESKGz6OMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZ3taq8u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E753606A31D;
	Wed, 16 Dec 2026 15:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZ3taq8u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71FCC1F0156A;
	Wed, 16 Dec 2026 15:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433950;
	bh=M+h7OtdEb8YStB4invMSkGYT1MiiS5GfFHovb4EsIKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IZ3taq8utyKz/5DosvkeSjZR/4H+G9PpFTBDVJ2TBvxZ2TwBgIioYFpcuhepunb9P
	 qUP9hkEYa2HajKIX5QZhahRPfS00tQGCwWqVj2BBphTWMN1LtxYPKu5/4O/OZ13MGQ
	 9O6UbYKeTuQroazKqQkik4Lvld0y4jWrQmF5rq7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0386/1124] ext4: preserve force-fsck requests across unmount
Date: Wed, 16 Dec 2026 15:42:07 +0100
Message-ID: <20261216145352.071886913@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit cdecc68d94a7f35284e36ea80bc7a09bd7cb42b8 upstream.

EXT4_TUNE_FL_FORCE_FSCK sets EXT4_ERROR_FS in the on-disk superblock
but leaves s_mount_state unchanged. On a normal read-write unmount,
ext4_put_super() restores s_state from s_mount_state, clearing the
requested flag.

As a result, a successful EXT4_IOC_SET_TUNE_SB_PARAM call can be lost
before e2fsck runs: after unmount it treats the filesystem as clean
and skips the requested check.

Set EXT4_ERROR_FS in s_mount_state as well, matching the state handling
in ext4_clear_journal_err(), so later superblock updates retain the
request.

Fixes: 04a91570ac67 ("ext4: implemet new ioctls to set and get superblock parameters")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Link: https://patch.msgid.link/20261027035857.72265-1-dennylin0707@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ioctl.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1384,8 +1384,10 @@ static void ext4_sb_setparams(struct ext
 		    EXT4_FEATURE_INCOMPAT_CSUM_SEED)
 			es->s_checksum_seed = cpu_to_le32(sbi->s_csum_seed);
 	}
-	if (params->set_flags & EXT4_TUNE_FL_FORCE_FSCK)
+	if (params->set_flags & EXT4_TUNE_FL_FORCE_FSCK) {
+		sbi->s_mount_state |= EXT4_ERROR_FS;
 		es->s_state |= cpu_to_le16(EXT4_ERROR_FS);
+	}
 }
 
 static int ext4_ioctl_set_tune_sb(struct file *filp,


