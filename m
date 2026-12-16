Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442427;
	b=fOxE0cTZZA635z6fvMYnufNeSF77hHC4vY94r+EbXoJtKX7mRGHyTn234h+ILkyvwmHK
	 qXGfT0tOwtuGRekb0LOE9E5o8cjJbzQaILoK3jDjQ7MGcCjtPNomzXQKAvKuMXKpS/xzp
	 yINgFeWUTc0Zt50i98d0bvsGz8iNVBYytObCEb41xsWIPc8f6/9uDuj+SghF5QMluTL16
	 9OKJ0t1x+CZpeJ6bGsa7YpgLSR1WJfp56YIdQNRxYMGr1Sy4ETlQz4OLT5oR51RrCZ7tg
	 Isse4Pqe7B5n5w/U6vRhAirK9FIOy1SO/6kWyXM3A5uVaHUllHDlS4yFMDn3jbcyn3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eh18hCArE1AIZc5/HrPIY4+76p+WZspKc1PI0uIEoPw=;
	b=AiTOLw+Txi/57uz1iSWghaOkYbqE83eBcfNQEOnYL7kZI5r/K0bSrloQ5ZwYHsEQqXS7
	 s3pRqP1IfibiZdav1U6+tlOM2PrvDB84o235MUkpuVyLp5YMzahD49q4RWRJc094/UV32
	 kjiAxy9bXBz2PWq5ZwEMhdYJx+eayEE9Xn5VkEfuG1EsjvwI90qDRtjuJYW7N0CW+QMMk
	 oisjxXxVdFVMmbOo3nSgMaGiYZD0ArhuSMoAtzeL10pVx70YhgpzzRbSFfwoiqlY+9RwZ
	 oXBu0LE5kKEdy82k4LxFn3U33icBPz4hPsG1Rx4VetEKueQ0bNcndb6NbTrD/DZsZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIzymnT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C2A606A321;
	Wed, 16 Dec 2026 17:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIzymnT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDAB11F00936;
	Wed, 16 Dec 2026 17:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442427;
	bh=eh18hCArE1AIZc5/HrPIY4+76p+WZspKc1PI0uIEoPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cIzymnT5kyVD37O/O/XcwRxVQiG9aWeGQoclG+mVPorrRlc6mwx9ezJPO2hqf5LFE
	 cDQdexqkE1xL6YLijGB0bJO0Ybe7+gDGLUdvreHwez0Z2prR2uvPI4S4xKVgqZmdmY
	 nmDkYVDU/Ya42anzvpHG+1Q64PfJPYXNmpZnxV28=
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
Subject: [PATCH 6.6 032/631] net: dont leak pidfds through a short SO_PEERPIDFD optlen
Date: Wed, 16 Dec 2026 15:43:28 +0100
Message-ID: <20261216145254.785658150@linuxfoundation.org>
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
[ sashal: Moved the length check from sk_getsockopt_peerpidfd() into the inline SO_PEERPIDFD case in sk_getsockopt(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 698f51d86a9df..01539769fa2ba 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1789,8 +1789,10 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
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



