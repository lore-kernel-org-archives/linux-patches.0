Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433845;
	b=rhoPAov5uzs0pqFdAnswhuOfvD57LJ3UjYyRSYUnDFt2J559vNTkeQfT0YbM4FQ3SA26
	 yiO9dZB5np/dNO29Wi7+fe1PUEYWanYUoCQ+4W4TJ/Og7go5/SJi4E9N6PRirgvwajf9v
	 35eLyNeg3yPfrXewTopZzAXiPwFefL75PE0saWbbpFMQDmTQjbKh6LF+4F89MBRQnOw+U
	 OvUI9Ph1RrEx+boZM9yU+HMLi5RdJu/qHKDb6P6TlD02ctrXEG8ZZaoZ+e5w+X248DVh9
	 QIvanyBc+uwQH+p7QBTClUVeQnoCzDw6Hdq886FGoiai75VGSGSaC1O4SunwP1/AgTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nk7fj93nakUtLnvxcfivb5RpJlU9aJKzf1DikCvvAQo=;
	b=Clf6kqa8aprJVRommTyIflPGQ54x6/YhZLmlay1AKWGAzEMLipOA3d8Enbv6tuGs+Bts
	 /YJ4tPZC6MasrqJw8FqKgOfony5LMrLtF2BdEKPXMnibpS5d9GuI3dJFpzyXM0Zo1w/FF
	 7WC8q7u7+o4k7oByADrLTyprRqoa7+vm5+UP5jq33s7gWW0570u3y72egNPLzLjisKGQ7
	 cmpvry6eTvMWlNydGK3M62uJ/yNim0YGeEcRzVje6kcO4QYKJLyZ/a4IfQ+YWxL6v6nsb
	 jYKOJgKxZX3y0kIFe6kqmS8rrVWg00EflW2tr0wd5C61yVEh3gXO4KXx6qembC6UIcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zbs53RFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFF8606A31D;
	Wed, 16 Dec 2026 15:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zbs53RFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AA441F00936;
	Wed, 16 Dec 2026 15:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433845;
	bh=Nk7fj93nakUtLnvxcfivb5RpJlU9aJKzf1DikCvvAQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zbs53RFDz8Q4kcdAJMNdn7JIYFt2OvL+wuiOTa21Mq7muU3dmxyX2b3OTzbVQRYUY
	 PfZznNWoZKv86Xf0MWQDWWio5iphbAtJ3WTl0H24NgVFYUrXhwit/NIUJjzWMN0FK6
	 zaKq2tj4FZXTE2GmBAyvVLL0YNQ3nDIKrz3Q3pEw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omar Ramadan <omar@blockcast.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0341/1124] amt: stop receiving before amt_dev_stop() tears down its state
Date: Wed, 16 Dec 2026 15:41:22 +0100
Message-ID: <20261216145350.981003653@linuxfoundation.org>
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

From: Omar Ramadan <omar@blockcast.net>

[ Upstream commit cd057fd9c742cd37a210452c8ffff1777a3fd205 ]

amt_dev_stop() clears amt->sk and waits in synchronize_net(), but the
socket's sk_user_data still points at the device until
udp_tunnel_sock_release() clears it afterwards, and nothing waits for
readers then. An amt_rcv() that loads the pointer after the grace period
can still be running once amt_dev_stop() has cancelled event_wq and torn
down the relay's tunnels. A gateway can then queue a received
Advertisement or Membership Query on event_wq again, and a relay can
link a new tunnel from a Request and arm its gc_wq. Either work can then
run after the device has been freed.

Clear sk_user_data before the grace period, so synchronize_net() also
waits for every amt_rcv() that can still see the device. Once it is
NULL, amt_rcv() drops the packet and amt_err_lookup() ignores the ICMP
error.

The race is as old as amt_rcv(). From commit 3cf7203ca620 ("net/tunnel:
wait until all sk_user_data reader finish before releasing the sock")
until commit 72d3b9a4c2b1 ("udp_tunnel: Remove synchronize_rcu() in
udp_tunnel_sock_release()."), udp_tunnel_sock_release() waited for
those readers after clearing sk_user_data, which hid it. The wait was
removed because each tunnel driver frees its fast-path state only after
a grace period, but amt_rcv() does more than read that state: it queues
work and links tunnels that amt_dev_stop() must already have stopped.

Found by code inspection; not triggered.

Fixes: cbc21dc1cfe9 ("amt: add data plane of amt interface")
Fixes: 72d3b9a4c2b1 ("udp_tunnel: Remove synchronize_rcu() in udp_tunnel_sock_release().")
Signed-off-by: Omar Ramadan <omar@blockcast.net>
Link: https://patch.msgid.link/20261110210538.217936-2-omar@blockcast.net
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/amt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 4e51269de3ca6..63636fce88375 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -3062,9 +3062,14 @@ static int amt_dev_stop(struct net_device *dev)
 	disable_delayed_work_sync(&amt->discovery_wq);
 	cancel_delayed_work_sync(&amt->secret_wq);
 
-	/* shutdown */
+	/* shutdown.  Detach the receive path as well, so that once the
+	 * grace period ends no amt_rcv() can still see the device and queue
+	 * work after the teardown below.
+	 */
 	sk = rtnl_dereference(amt->sk);
 	RCU_INIT_POINTER(amt->sk, NULL);
+	if (sk)
+		rcu_assign_sk_user_data(sk, NULL);
 	synchronize_net();
 	if (sk)
 		udp_tunnel_sock_release(sk);
-- 
2.53.0



