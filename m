Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917075;
	b=NDG3wXBpJ2C3LxTFL1ARxJTGQGAaMdZNic2FX49BJCcwnFsWm5KI1CcI+GKI2r4/Ry7g
	 pP3o9QrVEe8mRVFgPcYab0+kpBC0sA8k2yavX5O5r0CCIgDEDgKZfJXtl2bj65jmuJln/
	 xllGO/n3IFxAIZSAD2xM0TgqHJ6v5g9zVKL9em84RCbrtKg4mQ1sOTMF2B5HeuzkJUT/D
	 HFh00eutoDmTosaZ1ie4dvUYXp495s897ku3juWyEuMzvYAxkQaTRbH+0ugDXD+NMxr0b
	 xJc+AaPZX7sCGgYu8K1HTr8m9ns8mdWoHHOqMbTHI4J8JuX8fzJhDkPo2xwmSe7FMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRpK1Gvf1b/Zfus6qF/8NCHqXpz0G5b5/c5jTQKMwmA=;
	b=4LPklIJLOiE0ZxWsyRWJwH4TGEq26J+wt0dfStQyCOG6WdPY67DQEDqiO61uhrIKjtDJ
	 P1zP20HdCOS/qPaIJ7v1BzEIm9r/bMgdDUEkL/2/eH3wtc1VMy0zPmBtvB2g4SVNywhy5
	 cMCGIiqHUZCCgfqh9iSiu1qGQR7wChFhQSVUsF1AUycSMpcAMhW8ZdUrpxsWvN1TEYFfX
	 XhS+/InCuZKuoy4dCszVupU8VZ8tgRY0oq2P+GFNTJuL5QoG6dmc9bosys3k0t91IlltM
	 eonwk5NgoQ58xDFnkVkjC4cWDHL1ERJZWWl5K2JXOG3R8m1Os4zA3aV2M+Hciw5pbjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0A3ggiFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF3A606A327;
	Thu, 10 Dec 2026 15:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0A3ggiFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3071F00936;
	Thu, 10 Dec 2026 15:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917074;
	bh=PRpK1Gvf1b/Zfus6qF/8NCHqXpz0G5b5/c5jTQKMwmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0A3ggiFogULhewcfCPoyn52jC6nuLOUCqeK7M6RB81Ek1/CxRE3G9pmi0LHW82Ptx
	 3GkIfpjlNmYiR4oUcYrTPaxgVbm3gdCKbY9YtQoqD48VdjKxFGKvZuMgZRIYyTXjb3
	 0bMucPbUIz+sbbvRP1vEEI6gV300SIEJy1ibEObA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SeungJong Ha <engineer.jjhama@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 099/443] net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open
Date: Thu, 10 Dec 2026 14:35:02 +0100
Message-ID: <20261210134022.599379282@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: SeungJong Ha <engineer.jjhama@gmail.com>

commit a233b32f1a124a0b878071aa75f3f85a6f1bccde upstream.

When netpoll is attached to a device, __dev_open() takes
npinfo->dev_lock through netpoll_poll_disable() before calling the
NETDEV_PRE_UP notifiers, but returns without releasing it when a
notifier vetoes the open. The next attempt to open the device then
sleeps in down() with RTNL held, and every other RTNL user blocks
behind it.

For example, with netconsole on a wireless interface, cfg80211 vetoes
the open while the wiphy is rfkill-blocked. Release the lock on that
path, as the ndo_open() error path does.

Found by an AI coding assistant reviewing __dev_open(). Reproduced in
QEMU on an unmodified net tree with mac80211_hwsim built in and
netconsole bound to wlan0:

  ip link set wlan0 down
  echo 1 > /sys/class/ieee80211/phy0/rfkill0/soft
  ip link set wlan0 up    # fails: RF-kill
  echo 0 > /sys/class/ieee80211/phy0/rfkill0/soft
  ip link set wlan0 up    # hangs in D state:
    down
    __dev_open
    __dev_change_flags
    netif_change_flags
    do_setlink

With this patch the last command succeeds. Selftests were not run.

Fixes: ca99ca14c95a ("netpoll: protect napi_poll and poll_controller during dev_[open|close]")
Cc: stable@vger.kernel.org
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
Link: https://patch.msgid.link/20261118-netpoll-preup-veto-v1-1-7d3fdf101d3a@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/dev.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1489,8 +1489,10 @@ static int __dev_open(struct net_device
 
 	ret = call_netdevice_notifiers_extack(NETDEV_PRE_UP, dev, extack);
 	ret = notifier_to_errno(ret);
-	if (ret)
+	if (ret) {
+		netpoll_poll_enable(dev);
 		return ret;
+	}
 
 	set_bit(__LINK_STATE_START, &dev->state);
 


