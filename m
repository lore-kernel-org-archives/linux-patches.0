Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913926;
	b=NpkrmryZLsQGFnfLyAXnmR0vldmAOY5K9jmS9a3CDhesiyVi8EayR2NlMsLFhbUJwexL
	 QXxp8zlBffKMe4ROeVi19nVFwRwwmMs5gloQurkBnCAXboy+zNQ4/SCAX3z8cWVgtHEfJ
	 SCZ2/LRxRU4QIGJamEvK7HtOZtPvtreU6VGkc/1T4NZGQoWur9NiFdP4Cj0AlsHsmHPAa
	 NgLr9Iy5FBE5cgs9+CQmaY0/0GfxUkQbf7EfqCnptLjeoDbPCoAbqlNLaP26PcT82QkS0
	 MxtvceWmlVRn/hr5P0MEr1dAwWAhjANOBesJJgeCKvXp6R3wGC5hGoev4zuGi41FMXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mjxHRrJYDBv6EgbJtEny0SUBaRpNBgtbY52yfm7qYxE=;
	b=RnpJyHdDYQLRPUQm0xMneoN57Jk+yYlthxKQ3XMQLMg4k/CQj0Xk3iE5yJ0HyiNPLX9/
	 Lji+ZK7PydfkkG3OJkTJVOYwN7c5JzNBE7KBV/tCWRLSo8IdD6GJs+rGqKRBtZaNxzmhj
	 jUMl35375003B6bSaPCQghgG7huCEq9l0I1zyeUVHCgNR+4CYsK9vm5Lgwam1ciFyGULW
	 xgFmy5uIdBOsojUhG9Jjo4XMBUsnYC9lAddmijNv+uI/fVdYOTXaiCrftjuv/HT6tjSrP
	 d0t6ex9wdTI/Q6aNMZaDs8JSNFEQ5skYTZMxtD89/RVhgl3w3lnVy8nTCQ9B662dWEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZMBYKM2r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DDC606A329;
	Thu, 10 Dec 2026 14:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZMBYKM2r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C764D1F00A06;
	Thu, 10 Dec 2026 14:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913926;
	bh=mjxHRrJYDBv6EgbJtEny0SUBaRpNBgtbY52yfm7qYxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZMBYKM2renk4ib7jKKCPiYsQYPPiBmYVwbNcnFTl+31C0D18+ZJtIxGf6lDrR7WwK
	 BGZ82EitPcyGh2yqmmsMUzfmTgPU2sGC+yIz6S1zPy4yt1NLPu8ql364AtJ+wjtjRI
	 if6PmT+GHx6p7oBfIk7+IILHUWKdGJwSdhSJ4KI4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Tanuj Sharma <ertanuj96@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	"Claude Opus 4.6" <noreply@anthropic.com>
Subject: [PATCH 6.12 058/592] net: rose: fix OOB read in CCITT facility parsing
Date: Thu, 10 Dec 2026 14:32:09 +0100
Message-ID: <20261210134033.832876315@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tanuj Sharma <ertanuj96@gmail.com>

In rose_parse_ccitt(), the 0xC0 (variable-length) case validates that
len >= 2 and that the length field l is in range [10, 20], but does not
check that the remaining buffer can actually hold l + 2 bytes before
performing memcpy operations at offsets p+7 and p+12.

With a short facilities field (e.g. 2 bytes) and l=10, the memcpy calls
read up to 15 bytes past the buffer into adjacent heap memory. The
overread itself does not reach userspace: rose_parse_facilities()
catches the overshoot with WARN_ON(len >= facilities_len) and returns 0,
so the facilities struct (a local variable) is dropped before
getsockname()/getpeername() can see it. However, any ROSE neighbour can
trigger the WARN remotely (over the air or via AXUDP) with a crafted
CALL REQUEST, which causes a reboot on systems with panic_on_warn set.

Add the same bounds check that rose_parse_national() already uses for
its own 0xC0 case: if (len < 2 + l) return -1.

Found by manual code inspection during a security audit of bounds
checking patterns in facility parsing. Confirmed with a userspace ASan
reproduction of the same code path.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reviewed-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
(cherry picked from commit 781bf5939b1a3203916f43e8240af20f0fd56c15)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rose/rose_subr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/rose/rose_subr.c b/net/rose/rose_subr.c
index 3f5effe7977f0..cd9201eeaee0e 100644
--- a/net/rose/rose_subr.c
+++ b/net/rose/rose_subr.c
@@ -369,6 +369,8 @@ static int rose_parse_ccitt(unsigned char *p, struct rose_facilities_struct *fac
 			/* Prevent overflows*/
 			if (l < 10 || l > 20)
 				return -1;
+			if (len < 2 + l)
+				return -1;
 
 			if (*p == FAC_CCITT_DEST_NSAP) {
 				memcpy(&facilities->source_addr, p + 7, ROSE_ADDR_LEN);
-- 
2.53.0



