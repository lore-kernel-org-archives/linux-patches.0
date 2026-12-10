Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913513;
	b=T7RdKaYFquvJh3nRieWrZ/feX+9MQ5fhUBcP+zup+R6mh4V1uEbs90Poxdmp1PHJWU8c
	 2preEW8LAcvg3SADmjt9gIJIYwAGjx958UR1NzhtkXiN+G6dEOAMXpv332XKvC+uXKzDN
	 JueXHMsU8GV5r5hlm2HQX0NvrgR0IywXBDRqG52EHVSZtw7YCArYWyGCsF6/OjbRCRXaw
	 pA8Dr3JJEY9DfrXx6RMoLildD1+3gaqDU02CP8EUHbTHCJNafVemC+hZrdAGg3aIQMfhv
	 A2cEi8eFPJNcunvWQfc9rQn9K8Muhx4DQU7rey+9ONmAgMNfY6a27ILQoT7A30xpTMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YhOswEJUvysmBebIH9WgL4+t/5Vk6aIUbn9kOSnTUlo=;
	b=Ww3ycyVwyItxBVCCRxs3XRcrrTP50Lf7RgJD6IqOz439dDxC4Ne6f57HtSoSbQt4fW5h
	 /h41AtaNuVgzFjqAYim3rv3JzUgSo85whW4XuQqiaIvRdjY3+RD7k2CgkX6JUM33pWDUm
	 2Nyx6Q9fdPmlYafP2ldq4Itr9qonhWvPZnzACWEMFS/nqstEO8GhXm/SWbbxz7PQw859f
	 DJzHMDv3KhQOqQjTW5nSY2EmtV1ntTeYfQFgc1a9k0DeCty7KOcfST+l7xf+4zPFEoXhn
	 9AcSDWmrpfY4/I+GHn0vCBDJ/FcU4dwSfbyq3FcYNcF4G3kwxhEVQ+C+beR0MrJaAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kazyV8uC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E07606A31D;
	Thu, 10 Dec 2026 14:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kazyV8uC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92911F00A04;
	Thu, 10 Dec 2026 14:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913513;
	bh=YhOswEJUvysmBebIH9WgL4+t/5Vk6aIUbn9kOSnTUlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kazyV8uCw0XHfm7t2i0BgAchRlehOWiULwLzIBlw1vtedOo9leZta4UDoI2NkrohB
	 WnCwu/LJRt15eTuOgsNwceFw3eQXmyDYWMszU1HXDoQWpIz+pzffBJYI4nxyiAh2JK
	 3GXmJF0Bs2RHAoV9+WSpF3pEVHlm2GJbIWEu/Nu0=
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
Subject: [PATCH 6.18 517/588] net: dont leak pidfds through a short SO_PEERPIDFD optlen
Date: Thu, 10 Dec 2026 14:39:49 +0100
Message-ID: <20261210134045.067822181@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[ sashal: Moved the length check from sk_getsockopt_peerpidfd() into the SO_PEERPIDFD case in sk_getsockopt(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/sock.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1907,8 +1907,10 @@ int sk_getsockopt(struct sock *sk, int l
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


