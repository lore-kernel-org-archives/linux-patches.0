Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911825;
	b=3BTUayHKWO1zPC9Ikj9A1gEqrsSx9VNl/7yP32xfOCWU/39D/b2iavIlNR3fd5KZnT9M
	 tUqpt6sh9dVerUQBcdqTZAVZBw0bBijhRKtIKyQRSiwiF7jB1y7H1McL0BI/k64lBv9aJ
	 EC5i8JE1JdNJw3A7mW6NHLdwBnuXPXB4R8if4O8xVF88MM00vp24YBa9p3bpPEfj+EODT
	 19q7amhDNT0oIADeMrhVBNktp8Fty5zDBnPjwYvkZMD6blCT8811ThmYT3SCto5Xsj2Sn
	 qjBQHYwXwmCuIidvJ94ZiBjyspo64TrEIIzTHrGMR28DZlp+ozmGW1VNwa9pdGFDLBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CsigCzCjNoc6054lEcfQ3jBlLWvItIljasfS6xIWWsg=;
	b=RK0og5fboB1D4LPGAuqwmb5ZwjsfugReeKz3d5z24CnX1gYLwIqMRdGufYhKycqQpA6Z
	 KRpliCAR/8fM3bnWsnHz4o8cMbTefp8GjGDYc9JuQvB0pfMSLURQs6G9jIsQLF5a/YlhM
	 kfXT5QRHFW9y0FE3lfq1b/3/KXLJGIqqHnD+Ji2jN73AJmz9SO4xlpyBH4YvDB8dAJ46v
	 rCLKxH+htVRNHMUKGi+BlGSzbdkAmJKr8DPsrfVJjDAm6Ay85tg1mzOXMkK+R5Dhp3Y62
	 paK0UHs0VDMw1q94GoZF36nsMWVoDAa+E0gk+fPErpjnjXnzzvGwP7zN1Hh9ZdtCyjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ir52Esel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231E9606A31A;
	Thu, 10 Dec 2026 14:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ir52Esel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765D61F0092B;
	Thu, 10 Dec 2026 14:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911825;
	bh=CsigCzCjNoc6054lEcfQ3jBlLWvItIljasfS6xIWWsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ir52EselOYQQ+UyVAHvx9hpxQxo2y4tapa358GcyA2vxGIzrOYROR/+WHsJUYY+O0
	 WtWxTy/w0kqGyDqF2cGeLKTbuJpIas4SnSv6FGtmQDoioga0P37eAW1F+o/1DtfTJM
	 ybBG6wVG44QLua2uWwhkhrLR2PxOoC16kRMNQ+Tc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SeungJong Ha <engineer.jjhama@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 095/588] net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open
Date: Thu, 10 Dec 2026 14:32:47 +0100
Message-ID: <20261210134034.522895125@linuxfoundation.org>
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
@@ -1687,8 +1687,10 @@ static int __dev_open(struct net_device
 
 	ret = call_netdevice_notifiers_extack(NETDEV_PRE_UP, dev, extack);
 	ret = notifier_to_errno(ret);
-	if (ret)
+	if (ret) {
+		netpoll_poll_enable(dev);
 		return ret;
+	}
 
 	set_bit(__LINK_STATE_START, &dev->state);
 


