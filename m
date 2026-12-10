Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911311;
	b=2/JsKxb7/rBsZ17R5L/Sylq1c2EDmMcY4/p/sPOODv8xpaOakSD7HqydzBnQEsTRdXNH
	 wuTyrlv1XhpsOyi+ANpUXypvz3/lg1EJE3cWh1IclEzS8May3nvO9afP1PqZxnWEMZnYO
	 +B2IijJeS8zJ4E4Dv21fnS9npVwmg8OEWkJQIsL6XzI6i2mmc+gIv7GiFZVL+sOC4P5fL
	 /ivMdqD8nmEYKAnkYPhqhU/2ae8tPwFE6Wj1KYddZbbHVZZrnbHV98LGA1kuiwXCvkYEX
	 xSEsyNiKSYTNpd+hZVu5BKycgFxuqBjbmH6jtfGLo2uRsnNmjDyCEy9qPZQuJGns9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ii7QZ9yrnyvBBSDHHQiFKyGHZvBS8O/CO4AFoAODotA=;
	b=T/A6IhYrwwNtIwYKCxBqrb2dZBTcfoz16p+uml6I1PEk5bMpg5jQ0qkbVU08drw5rHAu
	 A/e/8zZ9koKAPbbCfSkwuFX09/2FekkP9SUlz70xxpA3Lwekc6sDNd3m/X2C0IdixJ2AG
	 OMkA/TWpVjrcMRzLNgL7njUgR1ppvVmBdwDHE8YTSOUrw87O51iCNffB5dG5SXY5cSO38
	 264MWILn/XNm3H3TRG43MkKt2AbVlQJoiq7mJCWVHLPLkeOB6HHfmcAumDUsYyOZYcvBf
	 ijOy81UDB00bTB1tZbaGF/Dv+w7O/0pijymybOxluu4W+juh37VC17q6F9E6+53IRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kSPOs149;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0055606A31D;
	Thu, 10 Dec 2026 14:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kSPOs149
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205E91F00A07;
	Thu, 10 Dec 2026 14:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911311;
	bh=Ii7QZ9yrnyvBBSDHHQiFKyGHZvBS8O/CO4AFoAODotA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kSPOs149ER60Ghj7StFytZ+oxwhBk0TXRzLsNWy59i+LzD7Jo7y9ZxTrHDQIDc6xP
	 iebycub7vqdCenz03bQYVBO1bkerL6ujJMlxNr8Wkjx+6+i2m+f65tf7Agod7nwk4k
	 taRYAAT5DP4t/7gEHNyl3C2HirCcyA4zkG4yJQhI=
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
Subject: [PATCH 7.3 422/509] net: dont leak pidfds through a short SO_PEERPIDFD optlen
Date: Thu, 10 Dec 2026 14:39:29 +0100
Message-ID: <20261210134034.564474178@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
[ sashal: Applied the length check directly in the SO_PEERPIDFD case of sk_getsockopt() because the shared helper is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/sock.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1923,8 +1923,10 @@ int sk_getsockopt(struct sock *sk, int l
 		unsigned int flags = 0;
 		int pidfd;
 
-		if (len > sizeof(pidfd))
-			len = sizeof(pidfd);
+		/* Userspace can't close a pidfd whose number it didn't get. */
+		if (len < sizeof(pidfd))
+			return -EINVAL;
+		len = sizeof(pidfd);
 
 		spin_lock(&sk->sk_peer_lock);
 		peer_pid = get_pid(sk->sk_peer_pid);


