Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436345;
	b=IOc+tSYokibp8IoQdQxBH/hd1sA4dkjOm0fZG4cqAFLowzVnKjV9vT+nhBKVoBo0vhgM
	 CoLpxaipQX3nmLPfQwoFXOKhoRJ65J1L0GchHa431I7JUqmTYaEHPsz554W2LASpVPAXz
	 ryTGSBoJZVN5iazE8haPBNOaRSywqskcsK5hQUawg8FK6CPEwOJiIjndVNZYeiqKUt2LE
	 UU4x9CgWoi3nZ1m6YILMfK8wfsugwN0MHETphX/2cjU3mQrd2ktBI3kDimUfmaOgw/un2
	 ykwfCtIbEtIA48amZ0Bfxx0hFisxcPqGa/8hvQxzmJQDAHb5ZRHqPIYuOmAyNMMjKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIws+9YGn8rFyYXyDB/rlEE8crCa610yZAwvM7Y6WHg=;
	b=Jw0I7rhg4KpTkokvEqrhIw0tGjR5Zry557WFtA+2cgEe3//MJyVhxBaNjRMdZj69JgGj
	 JxLx3Be8+/POnOq8OQVpvYhOcbd9IG3tFrNYYVnfRxlwIdsi+Q3PKL05K2nTQQIpDNtyL
	 HfjWQacKxSNPmk7QETOL02b4v0Aym13SsG2Q3clZP84h6EY3fsaYxM72OuVUUuARNxqlK
	 gq6BXJoaC90uiMrkGHSWwnlFEd0FgcNxITVrudSnLRT6TKfQ2pK2X6rQG3lWSREWTyJRu
	 Ak+eNUhxvmKZBa4CHwQMAcCDfxZqwrJO32fZ282ML36Bou5diH5yJzn2hNWrUC19YIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lj5TuMmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B746E606A31D;
	Wed, 16 Dec 2026 15:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lj5TuMmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F1B1F01562;
	Wed, 16 Dec 2026 15:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436345;
	bh=TIws+9YGn8rFyYXyDB/rlEE8crCa610yZAwvM7Y6WHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lj5TuMmn32E5kur+GExJu2/wwxVdJaG+AnksnDfdbPqXYu7yNfAu8B+YZtuhbC2VZ
	 8XGUOufzlwn7IjhYVeYznSY+E88tZK49mPwZZPmQC5AVvZWJfuuAWW5DdXDhBiP1UC
	 DVVB3P1Rwi2OS2TtUhLhHDmWkx8bjvihP2exyuJw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 1021/1124] selinux: do not include the creator sid as part of the superblock context comparison
Date: Wed, 16 Dec 2026 15:52:42 +0100
Message-ID: <20261216145408.333636672@linuxfoundation.org>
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

From: Stephen Smalley <stephen.smalley.work@gmail.com>

commit 257e60b24dd9ae827f5d2b57d070f6488a3bae81 upstream.

commit 5473a722f782 ("selinux: add support for BPF token access control")
introduced a superblock creator_sid field for use in BPF token access
controls based on the mounter of bpffs. This change added a comparison
of the creator_sid to selinux_cmp_sb_context() when comparing the
security options for two superblocks. However, this breaks mount(2)
with EBUSY when mounters in differing security contexts mount the same
superblock, as is the case for NFS submounts and exercised in the
selinux-testsuite. Remove this comparison; the superblocks need not be
identical in creator_sid, only in their security options.

Cc: stable@vger.kernel.org
Fixes: 5473a722f782 ("selinux: add support for BPF token access control")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index d538336d8d70..d1be82c27909 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -921,8 +921,6 @@ static int selinux_cmp_sb_context(const struct super_block *oldsb,
 		if (oldroot->sid != newroot->sid)
 			goto mismatch;
 	}
-	if (old->creator_sid != new->creator_sid)
-		goto mismatch;
 	return 0;
 mismatch:
 	pr_warn("SELinux: mount invalid.  Same superblock, "
-- 
2.56.1



