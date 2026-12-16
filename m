Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440344;
	b=aJyNjttL31zSF+Hiqu+fjISM7Lkb3rqTT4e8Xxo8CFDXYQj3YoMmd2rz2yzljwv5HFyE
	 rqUHxCDP4ldP3y39LMMBifIjJVcPWGjWggHX2dMf1fkDraq4mcmyGk0ZA1CI58Blbsan0
	 Ih/EasTQowgoTejsgr1Wyl/T0QT+dkiqBUEBjPWwuXBmopIyAdv15r0gZItvLo97kX8/z
	 9HiEFgdakgSZaQIb918HVHX7Z/CznVTGP3O0o4h1iUXGXXPi5R2pR8+gvbTX5Hruu8L4q
	 AMtDXLMDUbFXWuTqDE29qpOZ9m+cUTdNfM3kOmjvWr2b7jBXHQooy4Y8P+AU7IA69RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LPcJZAffK5LwyodsePO18Et/KXHnUlLhyyk7gx402Ws=;
	b=FF2cdl17XfsRvd06rONEm+labiwxZizyTiEe/eGb0CXhmWKNYWpQ9NKaO9HoeVn1iX4e
	 /EheRf/n8lO9f+0cQG1ndJLVT0CCpNLopCU1Le5UCy6HqoFrLUjFqGlDig7aJIb27ECm6
	 Nwu471BDPLECG6Nv7GH7eBw2PCfNNN9/aMokkAyLbgasP4IqO5F5vyK6HAI0D2i9YCt1c
	 /ZB+y+yM8gRNw8kuiEfKPTKMW6BWN+UtCnobNKIpTXJ1T4nFclyUrHsd/Jgs5L//ySFcN
	 pla0Bbo8HgG+wHdDGq11+jyMdi71+7RvoH15hMRXZ26vWX7U/E89HeHDU7MrY7kG4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vA24Unj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51679606A321;
	Wed, 16 Dec 2026 16:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vA24Unj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A423F1F01567;
	Wed, 16 Dec 2026 16:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440344;
	bh=LPcJZAffK5LwyodsePO18Et/KXHnUlLhyyk7gx402Ws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vA24Unj9I44FZKek/ddf/CGr6FnueNH4AXf6VZDXZgbTGvOj3tKhbPa23XseGI+i+
	 86gxwUMxCCoOLvX+A3YFmVqeQXrSZdAuUy9DURdmOOXMlBrACr3MYZs6YdHcGK+o+F
	 eIlVJ7OoBN4P/AELB21rBj47AzTpQUMoSNRGKwZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 035/747] net: dont leak pidfds through a short SO_PEERPIDFD optlen
Date: Wed, 16 Dec 2026 15:41:45 +0100
Message-ID: <20261216145306.498259576@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit fa827805a62967723f5a962da1849c627f8ad509 ]

sk_getsockopt_peerpidfd() caps the caller's optlen at sizeof(int) but
never checks that it is at least that large. sk_getsockopt() only
rejects a negative optlen. So with an optlen of 0 to 3 we still
allocate a pidfd via pidfd_prepare(), copy zero to three bytes of the
fd number to userspace, write the short optlen back and then
fd_install() the pidfd anyway.

getsockopt() reports success but the caller only got part of the fd
number or none of it at all. It has no sane way to find out which fd it
has to close and the pidfd stays in its file descriptor table until the
process exits. Calling it in a loop fills up the table.

scm_pidfd_recv() deals with the same problem for SCM_PIDFD. Since
put_cmsg() doesn't fail on truncation it checks the size of the control
buffer itself and sets MSG_CTRUNC before it allocates a pidfd.

There's no point in handing out part of a file descriptor number. So
fail with EINVAL if optlen is smaller than sizeof(int) before we
prepare a pidfd. Since commit e10899b2a098 ("net: add
SO_PEERPIDFD_THREAD to get a thread-specific pidfd") SO_PEERPIDFD and
SO_PEERPIDFD_THREAD share the helper and the latter inherited the bug,
so this fixes both.

Fixes: 7b26952a91cf ("net: core: add getsockopt SO_PEERPIDFD")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-205984@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261117-work-net-peerpidfd_short_optlen-v1-1-a93f56288501@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Moved the length check from sk_getsockopt_peerpidfd() to the inline SO_PEERPIDFD case in sk_getsockopt(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index fd313ad445ba7..f405f56abb3ce 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1867,8 +1867,10 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
 		struct file *pidfd_file = NULL;
 		int pidfd;
 
-		if (len > sizeof(pidfd))
-			len = sizeof(pidfd);
+		/* Userspace can't close a pidfd whose number it didn't get. */
+		if (len < sizeof(pidfd))
+			return -EINVAL;
+		len = sizeof(pidfd);
 
 		spin_lock(&sk->sk_peer_lock);
 		peer_pid = get_pid(sk->sk_peer_pid);
-- 
2.53.0



